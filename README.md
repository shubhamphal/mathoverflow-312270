# mathoverflow-312270

Lean 4 and Mathlib formalization resolving Question 2 of [MathOverflow question 312270](https://mathoverflow.net/questions/312270) (*Contact geometry: approximation of Legendrian mappings*, posed by Piotr Hajlasz on October 8, 2018 and edited on March 9, 2019) in the negative.

## Summary

Identify `R^{2n+1}` with `R^n x R^n x R` in coordinates `(x_1, ..., x_n, y_1, ..., y_n, z)` and equip it with the standard Heisenberg contact `1`-form `alpha = dz - sum_{i=1}^n y_i dx_i` (`IsContactMapAt`, `IsLocallySmoothContactApproximable`).

- **Main counterexample for `n = 5`, `k = 9`** (`mathoverflow_312270`): constructs a globally `C^1` contact mapping `f : R^9 -> R^5 x R^5 x R` (`R^{11}`) that is not locally uniformly approximable by `C^infty` contact mappings. The construction combines the iterated two-scale refinement identity of the degree-`4` cardinal B-spline on `R^5`, exact `1`-jet gauge contactomorphisms glued across a vertically replicated stack of punctured Legendrian pillows via an `l^32` collar gauge, a Cantor iteration driven by the smoothed suspension `S^8 -> S^5` of the quaternionic Hopf map `S^7 -> S^4`, smooth Morse-Sard omission reducing local smooth contact approximation to a smooth extension `R^9 -> S^5`, and a self-contained Cech-de Rham Hopf invariant and mod-`2` generalized Whitehead-product crossing obstruction.
- **Extension to all source dimensions `k >= 9`** (`exists_nonapproximable_contact_of_ge_nine`): for every integer `k >= 9`, coordinate projection produces a globally `C^1` contact mapping `f : R^k -> R^5 x R^5 x R` admitting no local uniform approximation by `C^infty` contact mappings.
- **Degenerate `n = 0` baseline** (`locallySmoothContactApproximable_of_target_zero`): for every integer `k >= 0`, every globally `C^1` contact mapping `f : R^k -> R^0 x R^0 x R` is constant and hence locally uniformly approximable by `C^infty` contact mappings.

All 3 exported theorems in `Mathoverflow312270.lean` contain no `sorry`, `decide`, `native_decide`, or custom axioms and depend only on the standard Lean axioms `propext`, `Classical.choice`, and `Quot.sound`.

## Repository Layout

- `Mathoverflow312270.lean` -- self-contained Lean 4 development (2 definitions, 3 exported theorems).
- `Challenge.lean`, `Solution.lean`, `comparator.json` -- statement/solution interface for [`leanprover/comparator`](https://github.com/leanprover/comparator).
- `paper/mathoverflow_312270.tex`, `paper/mathoverflow_312270.pdf` -- companion AMS LaTeX paper (33 pages).
- `formalization.yaml` -- [Palomar Registry](https://submit.palomar-registry.org/) `v0.4` metadata.

## Build and Verification

```sh
lake exe cache get
lake build
./scripts/check-lean-sources.py Mathoverflow312270.lean Challenge.lean Solution.lean
ruby scripts/validate-formalization.rb formalization.yaml
```

## Authors and License

Authored by Shubham Milind Phal and Gemini (Google DeepMind). Released under the Apache License 2.0 (`LICENSE`).
