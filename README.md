# A lower bound for Witsenhausen's counterexample at k = 1/10, in Lean 4

[Statement](Challenge.lean) · [Proof](Solution.lean) · [Metadata](formalization.yaml)

**This repository is a migration to Lean 4.36, made for registration in Palomar. It contains no new results.**
The main Lean development is [assets/Lean](https://github.com/kzhang66/kzhang66.github.io/tree/master/assets/Lean),
in Lean 4.19. It is the one that the paper links to, and it already proves
[the same bound](https://github.com/kzhang66/kzhang66.github.io/tree/master/assets/Lean/other-parameter-lower-bounds).

For effort weight $k=1/10$ and standard deviation $\sigma=5$, the infimum of the cost over all admissible
pairs of Borel control laws satisfies

    0.0523036481898 < optimalCost (1 / 10) 5.

No symmetry, monotonicity or number of jumps of the control laws is assumed.

## Layout

| Path | Content |
| --- | --- |
| [Challenge.lean](Challenge.lean) | The model and the statement, over Mathlib alone |
| [Solution.lean](Solution.lean) | The same statement with its proof, `Witsenhausen.lower_bound_tenth` |
| [WitsBounds/](WitsBounds) | The library. The bound is `ContactsV3.Hats.Check.strict_k1` in [WitsBounds/C3ProfResult.lean](WitsBounds/C3ProfResult.lean) |

The definitions of the model are those of [witsenhausen-palomar](https://github.com/kzhang66/witsenhausen-palomar). The
proof combines a price bound, finite transfers, area estimates and grid inequalities. Lean's kernel checks
every certificate that the proof uses. The programs that produced them need not be trusted. The
certificates are stored in compact form, and [WitsBounds/Packed.lean](WitsBounds/Packed.lean) decodes them while a file is
elaborated. The decoder is not trusted either, since the kernel sees ordinary numerals.

## Checking the proof

This repository is a Lake project of its own, with Lean 4.36.0 and the Mathlib revision pinned in
[lake-manifest.json](lake-manifest.json). The proof uses only the axioms `propext`,
`Classical.choice` and `Quot.sound`. To check it, run the following in this folder.

```sh
lake exe cache get
lake build
```

In our run, one replay of the proof through Lean's kernel took about 9.2 hours.

## Authorship

Kaiqing Zhang. The proofs, the port and the certificates were made with AI assistance.

## License

[Apache-2.0](LICENSE)
