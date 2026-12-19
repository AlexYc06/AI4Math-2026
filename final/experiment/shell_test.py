"""Test shell estimators on a synthetic divergence-free swirl, not an NS solution.

Run python shell_test.py to print a CSV, or python shell_test.py --check to
compare with the committed CSV. Only the Python standard library is used.
"""
from math import ceil, cos, exp, fsum, isclose, log, pi, sqrt
from pathlib import Path
import csv
import sys

ALPHA, B, NOISE = 0.4, 0.28, 0.25
L = log(2.0)
ANG = 3 * pi**2 / 4  # integral of sin(theta)^3 with spherical area measure
MASS = ANG * L * (1 + 1.5 * B**2)


def density(z, delta, c):
    """Integrand in z = log r for |v|^3 dx, after angular integration."""
    r = exp(z)
    rho = sqrt(r*r + delta*delta)
    amp = 1 + B*cos(2*pi*log(rho)/L) + c*rho**ALPHA
    return ANG*((r/rho)**2 * amp)**3


def integral(a, b, delta, c=NOISE, panels=128):
    """Composite Simpson quadrature with at least panels steps per octave."""
    n = 2*ceil((b-a)*panels/(2*L))
    step = (b-a)/n
    values = (density(a+i*step, delta, c) * (1 if i in (0, n) else 4 if i%2 else 2)
              for i in range(n+1))
    return fsum(values)*step/3


def ball(delta, panels):
    # Below delta*2^-12 the integrand is bounded by 8*ANG*(r/delta)^6
    # for the parameter range here. The dropped integral is below 3e-21.
    return integral(log(delta)-12*L, 0, delta, panels=panels)


def observe(j, phase, panels):
    d = 2.0**(-j-phase)
    r = d**(2/(2+ALPHA))
    def shell(radius):
        return integral(log(radius), log(radius)+L, d, panels=panels)
    value = ball(d, panels)
    return [j, phase, r, shell(r), abs(shell(r)-MASS), shell(4*d), shell(0.5),
            ball(d/2, panels)-value, value-(j+phase)*MASS]


def run():
    yield ["j","phase","radius","balanced","abs_error","at_4delta","at_half",
           "one_period_increment","detrended_ball"]
    for index in range(9):
        z = -index*L/7
        assert abs(integral(z, z+L, 0, 0) - MASS) < 2e-12
    for phase in (0.0, 0.375):
        for j in (6, 12, 18, 24, 30, 36):
            row = observe(j, phase, 256)
            coarse = observe(j, phase, 128)
            assert max(abs(x-y) for x,y in zip(row, coarse)) < 1e-7
            if j == 36:
                assert row[4] < 0.002
                assert abs(row[7]-MASS) < 0.001
                assert abs(row[5]-MASS) > 0.05 and abs(row[6]-MASS) > 0.05
            yield [str(j)] + [format(v,'.11g') for v in row[1:]]


if __name__ == "__main__":
    rows = list(run())
    if sys.argv[1:] == ["--check"]:
        with Path(__file__).with_name("shells.csv").open(encoding="utf-8-sig") as f:
            expected = list(csv.reader(f))
        assert expected[0] == rows[0] and len(expected) == len(rows)
        for got, want in zip(rows[1:], expected[1:]):
            assert len(got) == len(want)
            assert all(isclose(float(a), float(b), abs_tol=1e-8, rel_tol=1e-9)
                       for a, b in zip(got, want))
        print(f"PASS: M = {MASS:.10f}, {len(rows)-1} cases, two quadrature grids.")
    else:
        csv.writer(sys.stdout, lineterminator="\n").writerows(rows)
