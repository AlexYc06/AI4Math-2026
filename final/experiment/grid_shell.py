"""Bracket shell integrals of a piecewise constant 3-D velocity field.

Input: a real (nx, ny, nz, 3) .npy array of cell means on a uniform cubic
grid. 'origin' is the lower face corner, not the first cell centre.
The interval covers geometric boundary cells only. It is not an error
bar for the underlying PDE, a continuum interpolation, or noisy data.
"""
import argparse
from math import isfinite, log, pi
import numpy as np


def bracket(v, dx, origin, center, inner, ratio):
    if v.ndim != 4 or v.shape[-1] != 3 or v.dtype.kind not in "fiu":
        raise ValueError("expected real velocities with shape (nx, ny, nz, 3)")
    if not (0 < dx and 0 < inner and 1 < ratio and
            all(map(isfinite, [dx, inner, ratio, inner * ratio]))):
        raise ValueError("require finite dx > 0, radius > 0, ratio > 1")
    offset = np.asarray(origin, float) - np.asarray(center, float)
    shape = np.asarray(v.shape[:3])
    outer = inner * ratio
    if offset.shape != (3,) or not np.isfinite(offset).all():
        raise ValueError("invalid Cartesian coordinates")
    if np.any(offset > -outer) or np.any(offset + shape*dx < outer):
        raise ValueError("outer ball extends beyond grid")
    # Minimum and maximum squared distance to the centre on each closed cell.
    def bounds(n, lo):
        a = np.abs(lo + (np.arange(n) + .5)*dx)
        return np.maximum(a - dx/2, 0)**2, (a + dx/2)**2
    (x, X), (y, Y), (z, Z) = [bounds(n, o) for n, o in zip(shape, offset)]
    near, far = y[:, None] + z, Y[:, None] + Z
    low, high = 0., 0.
    for i in np.flatnonzero(x < outer**2):
        contained = (near + x[i] >= inner**2) & (far + X[i] <= outer**2)
        touches = (far + X[i] > inner**2) & (near + x[i] < outer**2)
        plane = np.asarray(v[i], dtype=np.float64)
        with np.errstate(over="raise", invalid="raise"):
            mass = np.sum(plane**2, axis=-1)**1.5 * dx**3
        if not np.isfinite(mass[touches]).all():
            raise ValueError("invalid velocity in sampled region")
        low += mass[contained].sum()
        high += mass[touches].sum()
    return float(low), float(high)


def selftest():
    inner, ratio = .25, 2.
    exact = 4*pi/3 * inner**3 * (ratio**3-1)
    width = float("inf")
    for n in (16, 32, 64, 128):
        v = np.broadcast_to([1., 0., 0.], (n, n, n, 3))
        lo, hi = bracket(v, 2/n, (-1,)*3, (.03, -.08, .12), inner, ratio)
        assert 0 <= lo <= exact <= hi and hi-lo < width
        width = hi-lo
        print(f"n={n:3d}  {lo:.7f} <= {exact:.7f} <= {hi:.7f}")
    try:
        bracket(v, 2/n, (-1,)*3, (.8, 0., 0.), inner, ratio)
    except ValueError:
        pass
    else:
        raise AssertionError("missing out-of-bounds check")
    # A second independent check uses piecewise constant velocities supported
    # on one interior and one exterior cell, with distinct magnitudes.
    values = np.zeros((32, 32, 32, 3))
    values[22, 16, 16] = [3., 4., 0.]
    values[31, 16, 16] = [99., 0., 0.]
    a, b = bracket(values, 1/16, (-1,)*3, (0,)*3, inner, ratio)
    assert a == b == 125/16**3


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("file", nargs="?")
    parser.add_argument("--self-test", action="store_true")
    parser.add_argument("--dx", type=float)
    parser.add_argument("--origin", nargs=3, type=float)
    parser.add_argument("--center", nargs=3, type=float, default=[0.]*3)
    parser.add_argument("--radius", type=float)
    parser.add_argument("--ratio", type=float)
    args = parser.parse_args()
    if args.self_test:
        selftest()
    elif any(x is None for x in (args.file, args.dx, args.origin, args.radius, args.ratio)):
        parser.error("provide file, --dx, --origin, --radius, --ratio or use --self-test")
    else:
        data = np.load(args.file, mmap_mode="r", allow_pickle=False)
        lo, hi = bracket(data, args.dx, args.origin, args.center, args.radius, args.ratio)
        print(f"shell integral (geometry only): [{lo:.10g}, {hi:.10g}]")
        s = 2*log(args.ratio)
        print(f"integral divided by 2 log(ratio): [{lo/s:.10g}, {hi/s:.10g}]")
