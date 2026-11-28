# Erdős 708: catalogue intake proposal (staging, not submitted)

The intended first two targets are:

- `IsLeast {k : ℕ | SizeSuffices 4 k} 5`
- `IsLeast {k : ℕ | SizeSuffices 5 k} 6`

These are already-proved finite results, not solutions of the unrestricted problem. The original Lean proof package is public at [00fbb23c](https://github.com/jjtripodo-lgtm/erdos-708-g4-g5/tree/00fbb23c3084daa88ea420aa9c74177127d5283f). The paper is [Hexagon 2611.00694v1](https://hexagonmath.org/2611.00694v1). The lower bounds are due to Erdős and Surányi; the matching upper bounds and formalization are by John Tripodo with AI assistance.

The catalogue's [existing statement repair](https://github.com/lefttosolve2/open-math-agents/pull/27059) is pending. The finite target definitions match its proposed at-most predicate, with positive natural starts. [FiniteTargets.lean](FiniteTargets.lean) is a small candidate adapter to the public package's `FC4388.Bridge`, which already exports the two least-value proofs. It is NOT self-contained on this fork; to test it, copy it into the pinned public proof package checkout and run that package's Lean toolchain on it. This adapter has not been compiled here.

## Separate additional candidate: coefficient-six theorem

The [public coefficient-six package](https://github.com/jjtripodo-lgtm/erdos-708-h6/tree/3785891552b8a3b7cc54c7849d80f41221ebe677) advertises the stronger-than-previous-coefficient upper bound `6*n + π(12*n)` for every signed interval of length M, with distinct positive source integers at most M. The exact proposition is in [Challenge.lean](https://github.com/jjtripodo-lgtm/erdos-708-h6/blob/3785891552b8a3b7cc54c7849d80f41221ebe677/Challenge.lean); [Solution.lean](https://github.com/jjtripodo-lgtm/erdos-708-h6/blob/3785891552b8a3b7cc54c7849d80f41221ebe677/Solution.lean) connects the original proof to it. It is a distinct proposed known-result target, subject to separate verification. No independent human review or external checker verdict is asserted here. The 2n conjecture remains open.

## Gate

Do not treat these work files as a proof submission. The catalogue has not yet registered these target IDs. No upstream PR is opened from this staging branch. A future proof PR must contain the exact catalogue target and one checker-compatible Lean file, with the original source and license credits, no extra files, and no claim that the general problem is solved. In particular, this branch cannot be merged upstream as-is. The original public source uses Lean 4.35.0-rc2; the platform pins Lean 4.33.1. Both the adapter and flattened proof closure need to be checked on the relevant toolchains. The standard file cap is 512 KiB; the combined finite public package's raw Lean source exceeds it, so per-target closure extraction and size checks are required.

Only already-public materials are cited. No unreleased source is included.
