# Ishango–Pell

Mathematical reconstruction by Marek Ligocký.

A unified integer reconstruction of the 22 accepted numerical groups of both Ishango bones using the Pell state (3,2), a linear generator, a quadratic control word and modular cycles 20, 30 and 60. The calendar bridge connects these cycles to maximal closure moduli 140 and 27720.

## Reproduce

```sh
python3 audit.py
lake build
lake env lean Ishango.lean
```

Lean 4 version is pinned in `lean-toolchain`; no Mathlib dependency. GitHub Actions runs the Python and Lean checks separately. The Python audit has been executed locally; Lean compilation remains to be confirmed by CI. The Lean source uses finite decidable propositions, without `sorry` or custom axioms.

## Data and scope

| Register | Accepted transcription | Sum |
|---|---|---:|
| M | 3,6,4,8,10,5,5,7 | 48 |
| G | 11,13,17,19 | 60 |
| D | 11,21,19,9 | 60 |
| K2 | 20,6,18,6,20,8 | 78 |

22 groups, 246 counts. The window is [9,21], derived in the model as [x², m20+1]. G is the gcd filter and D is the quadratic filter, with the fixed transcription permutation (1,3,2,0), zero-based, applied to its sorted values. M uses the reading 10 for its fifth group. The result is a constructive numerical representation of these transcriptions, including their prescribed order; the ordering convention for D is an input. Additional physical marks outside this transcription are not part of this dataset.

The finite certificate includes the exact matrix orders (both columns), closure values and all eight divisibility classes. The general identities Q(Tv)=-Q(v) and Q(Pv)=Q(v) follow by expansion; the Lean file checks the concrete seed and finite instances, not the general symbolic theorem.

## Source studies

- Ishango: Pellův mechanismus obou kostí, v2.0.
- Podstata kalendářů a univerzální Pellův cyklus, v4.0.
- Pole Q (developmental precursor).

No claim of historical priority is certified by the arithmetic tests.
