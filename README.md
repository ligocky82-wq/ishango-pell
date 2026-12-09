# Ishango–Pell: a reproducible Pell reconstruction of the Ishango bones

Mathematical reconstruction by Marek Ligocký. Software license: [MIT](LICENSE).

[Stable v1.0.0 release and downloads](https://github.com/ligocky82-wq/ishango-pell/releases/tag/v1.0.0).

Reproducible integer reconstruction of 22 transcribed groups from the two Ishango bones. The model uses the Pell equation `x² − 2y² = 1`, the seed `(3, 2)`, a linear generator, a quadratic check, and cycles modulo 20, 30 and 60. The calendar bridge connects these cycles to maximal closure moduli 140 and 27720.

## Reproduce

```sh
python3 audit.py
lake build
lake env lean Ishango.lean
```

Lean 4 version is pinned in `lean-toolchain`; no Mathlib dependency. GitHub Actions runs the Python and Lean checks separately. Both checks passed on the verified source: Python ran six tests, and Lean 4.19.0 compiled `Ishango.lean`. See [GitHub Actions](../../actions/workflows/audit.yml) for the status of the current revision. The Lean source uses finite decidable propositions, without `sorry` or custom axioms.

## Data and scope

| Register | Transcription used in this model | Sum |
|---|---|---:|
| M | 3,6,4,8,10,5,5,7 | 48 |
| G | 11,13,17,19 | 60 |
| D | 11,21,19,9 | 60 |
| K2 | 20,6,18,6,20,8 | 78 |

22 groups, 246 counts. The window is [9,21], derived in the model as [x², m20+1]. G is the gcd filter and D is the quadratic filter, with the fixed transcription permutation (1,3,2,0), zero-based, applied to its sorted values. M uses the reading 10 for its fifth group. The result is a constructive numerical representation of these transcriptions, including their prescribed order; the ordering convention for D is an input. The six-group K2 input is [Marek Ligocký’s adopted transcription](https://math.stackexchange.com/questions/5150183/), not the museum’s total. The [Royal Belgian Institute of Natural Sciences](https://ishango.naturalsciences.be/en/en-ishango-21.html) reports 90 major and minor marks on the second bone; K2 sums to 78. A mark-by-mark correspondence between the two counts is not supplied in this repository.

The finite certificate includes the exact matrix orders (both columns), closure values and all eight divisibility classes. The general identities Q(Tv)=-Q(v) and Q(Pv)=Q(v) follow by expansion; the Lean file checks the concrete seed and finite instances, not the general symbolic theorem.

## Sources

- [Ishango: Pellův mechanismus obou kostí, v2.0](docs/Ishango_Pelluv_mechanismus_obou_kosti_v2.0.pdf).
- [Podstata kalendářů a univerzální Pellův cyklus, v4.0](docs/Podstata_kalendaru_a_univerzalni_Pelluv_cyklus_v4_0_samostatna_prace.pdf).
- [PDF manifest and SHA-256 checksums](docs/README.md).
- Pole Q (developmental precursor).

For archaeological context and published groupings of the first bone, see [Vladimir Pletser and Dirk Huylebrouck, *The Ishango Artefact: the Missing Base 12 Link* (1999)](https://forma.katachi-jp.com/pdf/1404/14040339.pdf).

The tests verify the numerical reconstruction for the stated inputs. Historical use and the choice of transcription are separate questions.

## Cite

Use [CITATION.cff](CITATION.cff) and include the commit or release you ran.
