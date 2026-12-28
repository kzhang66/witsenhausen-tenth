# A lower bound for Witsenhausen's counterexample at k = 1/10

**This repository is a migration to Lean 4.36, made for registration in Palomar. It contains no new results.** The main
Lean development is [assets/Lean](https://github.com/kzhang66/kzhang66.github.io/tree/master/assets/Lean), in Lean 4.19,
which the paper links to. It already proves
[the same bound](https://github.com/kzhang66/kzhang66.github.io/tree/master/assets/Lean/other-parameter-lower-bounds).
The certificates here are smaller. The other migrated results are in
[witsenhausen-palomar](https://github.com/kzhang66/witsenhausen-palomar).

Author: Kaiqing Zhang. The proofs, the port and the certificate generators were made with AI assistance.

For effort weight `k = 1/10` and standard deviation `σ = 5` the infimum of the cost over all admissible Borel
control laws satisfies

    0.0523036481898 < optimalCost (1/10) 5.

No symmetry, monotonicity or finiteness of the control laws is assumed.

- `Challenge.lean`: the model and the statement, on Mathlib only.
- `Solution.lean`: the statement with its proof.
- `WitsBounds/`: the proof. The bound is `ContactsV3.Hats.Check.strict_k1` in `C3ProfResult.lean`.
- `WitsBounds/Packed.lean`: compact storage of the numeric certificates. `unpack_data` decodes a text into numerals while a
  file is elaborated. It is not trusted: Lean's kernel sees ordinary numerals and checks every theorem about them.

Lean 4.36.0, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. Axioms: `propext`, `Classical.choice`, `Quot.sound`.

    lake exe cache get
    lake build

The build checks about twelve hours of kernel computations in total, spread over 2,642 modules.
