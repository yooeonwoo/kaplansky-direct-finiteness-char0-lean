# Kaplansky's Direct Finiteness Theorem in Characteristic Zero in Lean 4

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24642430.svg)](https://doi.org/10.5281/zenodo.24642430)

A complete, sorry-free, universe-polymorphic Lean 4 (`v4.35.0-rc2` / Mathlib `v4.35.0-rc2`) formalization of Irving Kaplansky's (1969) direct finiteness theorem for group algebras over fields of characteristic zero:

> **Theorem (`Kaplansky.direct_finiteness_conjecture.variants.char_zero`).**
> For every field $K$ of characteristic zero and every group $G$ (in arbitrary universes), the group algebra $K[G]$ is Dedekind-finite: if $a, b \in K[G]$ satisfy $ab = 1$, then $ba = 1$.

## Exact Upstream Correspondence

`Challenge.lean` reproduces `Kaplansky.direct_finiteness_conjecture.variants.char_zero` verbatim in namespace, universe polymorphism, and type from [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures/blob/f606af160664c5a10952e9a957b100a1cd45bbeb/FormalConjectures/Wikipedia/Kaplansky.lean).

## Proof Architecture (`KaplanskyDF/Proof.lean`, 245 lines)

1. **Complex Group Algebra (`complex_direct`):** Given $a, b \in \mathbb{C}[G]$ with $ab = 1$, the element $p = 1 - ba$ is an idempotent with identity coefficient $p(1) = 1 - (ba)(1) = 1 - (ab)(1) = 0$. Left convolution defines a bounded idempotent operator $P = \operatorname{regular}(p)$ on $\ell^2(G, \mathbb{C})$ commuting with unitary right translations $R_g$. Taking $E$ to be the orthogonal projection onto $\operatorname{range}(P)$, right-translation equivariance gives the finite-sum trace commutativity identity $P(E(\delta_1))(1) = E(P(\delta_1))(1)$ (summed only over $\operatorname{supp}(p)$, without `tsum` or Parseval). Self-adjointness then yields $\|E(\delta_1)\|^2 = \langle E(\delta_1), E(\delta_1) \rangle = p(1) = 0$, hence $E(\delta_g) = 0$ for all $g \in G$, so $P(\delta_1) = E(P(\delta_1)) = 0$ and $p = 0$.
2. **Specialization from Arbitrary Characteristic-Zero Fields (`fromComplex`):** Given $a, b \in K[G]$ with $ab = 1$ and assuming $(1 - ba)(g) = c \neq 0$, adjoin the finite set of coefficients of $a, b$ and $c^{-1}$ to $\mathbb{Q}$ to form a finitely generated $\mathbb{Q}$-subalgebra $R \subseteq K$. Quotienting by a maximal ideal yields a finite field extension of $\mathbb{Q}$ (Zariski's Lemma), which embeds into $\mathbb{C}$ via `IsAlgClosed.lift`. Pushing $a, b$ to $\mathbb{C}[G]$ contradicts `complex_direct` while keeping $c$ invertible.

## Verification

- **Lean toolchain:** `leanprover/lean4:v4.35.0-rc2` / Mathlib `v4.35.0-rc2`
- **Axioms:** Standard Lean axioms only (`[propext, Classical.choice, Quot.sound]`); zero `sorry`, zero `native_decide`
- **OMA submission:** [`lefttosolve2/open-math-agents#40727`](https://github.com/lefttosolve2/open-math-agents/pull/40727) (239 lines; 67.8% shorter than the prior proof on `main`)
- **Independent checks:** `lake build`, `leanchecker`, `scripts/check-lean-sources.py`, `scripts/validate-formalization.rb`, and Palomar Comparator (`nanoda` + `con-ron`)

## References

- I. Kaplansky, *Fields and Rings*, Chicago Lectures in Mathematics, University of Chicago Press, 1969.
- M. S. Montgomery, *Left and right inverses in group algebras*, Bull. Amer. Math. Soc. **75** (1969), 539–540, https://doi.org/10.1090/S0002-9904-1969-12235-4.
- D. S. Passman, *The Algebraic Structure of Group Rings*, Wiley-Interscience, 1977.

## License

Apache-2.0 (see `LICENSE`).
