# Reproducing the checks

The project pins Lean 4.24.0 and mathlib revision `f897ebcf72cd16f89ab4577d0c826cd14afaafc7`. The Python diagnostic uses NumPy. From the repository root with Lean's `elan` toolchain manager, Lake, Python 3 and Git available, run

```sh
python -m pip install -r requirements.txt
lake exe cache get
lake build
python verification/check.py
```

The first Lake command uses the pinned dependencies and downloads mathlib's compiled cache. The build targets are all the Lean source files. The checker then invokes the Lean elaborator on each source, reads its `#print axioms` output, checks theorem names and runs the matrix diagnostic. Its exit status is nonzero if any of those checks fails. Use `python verification/check.py --save verification/local-run.json` to save a fresh report. The bundled report records the original exit codes, output, versions and SHA-256 hashes. [Actual run](run.json) · [Verification driver](check.py) · [Dependency lock](../lake-manifest.json)

To reuse a compiled checkout of the exact same mathlib revision, run the following command from the project root. Supply paths appropriate to the local installation.

```sh
python verification/check.py --environment /path/to/mathlib4 --lake /path/to/lake
```

## What Lean checks

| Source | Formal statements covered |
| --- | --- |
| [ChoiContraction.lean](../lean/ChoiContraction.lean) | Complex entrywise product Kraus expansion, the full transpose of the middle effect, its Gram decomposition and positivity of the associated quadratic form. |
| [NetworkCuts.lean](../lean/NetworkCuts.lean) | Given extremal minimum shores, an undirected pair crosses all minimum cuts exactly when it joins the two extremal regions. Cut trimming under submodularity, direct-edge accounting, the residual capacity identity and the gain criterion given the two inequalities are also checked. |
| [PrivacyBound.lean](../lean/PrivacyBound.lean) | The lemmas `crossedPair` and `weightedAcceptance` derive the scalar bound in Appendix C from the fourth-power estimate (6), nonnegative weights, a permutation exchanging key indices, and the matrix-to-test estimate. The remaining lemmas check the separate population optimization in Appendix G. |
| [ChoiBell.lean](../lean/ChoiBell.lean) | Normalized Bell contraction on a Choi matrix for arbitrary complex matrix entries, and the exact thinning probability for variable input dimensions. |
| [ZeroKey.lean](../lean/ZeroKey.lean) | Existence of positive local balancing weights with a common scale for the four populations and the coherence, the binary odds and fourth-power threshold, and scalar consequences for the distance from private states. |

The verifier accepts subsets of the three standard axioms `propext`, `Classical.choice` and `Quot.sound`. The common-edge set argument is axiom-free. The matrix trace-norm inequalities, purification and instrument arguments, entropy bounds, and operational distillation and capacity reductions are mathematical proofs in the manuscript. Passing the Lean checks certifies the statements encoded in the linked files. [Paper](../PAPER.md)

## Numerical diagnostic

The current run checks 25 named lemmas. The geometric-mean interpolation in (7), the identity between signed comparison traces and branch sums, and the adaptive tree normalization are arguments in the paper. The verifier checks the scalar sum conditional on those inputs. [Current run and axiom lists](run.json)

```sh
python tests/check_repeater.py
```

The fixture uses a fixed pseudorandom seed and genuinely complex matrices. A PPT link from a rotated Tiles construction, local filters, middle effects of ranks one and three and an entangled Bell-simulation input probe different matrix conventions. The test compares direct and Choi descriptions and checks that omitting the middle transpose changes the result. An independent rectangular channel test gives postselection probability $1/9$. These finite examples help detect implementation or convention errors. [Test code](../tests/check_repeater.py) · [Recorded values](run.json)

For two NPT links the script evaluates the mixed weights by direct matrix contraction, checks (6) including the diagonal pairs and verifies both total traces. A second pass uses a deliberately indefinite transposed majorant. SWAP checks use local shield dimensions 2, 3, 5 and 8. Bell measurements with all outcomes and explicit corrections test saturation for ranks 2 and 3.


## Network checks

Run `python tests/check_network.py` to reproduce the graph checks. The driver also runs this file and records its hash and output. The examples use exact integer capacities. For four labeled vertices with terminals fixed, the six base weights each take values 0, 1 or 2. The six possible added pairs independently receive weight zero or one, yielding 46,656 instances. Another 400 seeded cases have five to eight vertices and varied assistance budgets.

The script compares enumeration of all disjoint terminal shores in (N1) with an independently computed residual maximum flow. It checks extremal shores against every minimum cut, strict positivity against the common-edge condition, the undirected capacity constraints and node balances after internal rerouting. These checks concern the graph reduction. The quantum achievability and converse, including the operator inequality and asymptotic error control, are arguments in the manuscript. [Graph diagnostic](../tests/check_network.py) · [Run](run.json)
