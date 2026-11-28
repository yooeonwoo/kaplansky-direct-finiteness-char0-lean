/-
Copyright 2025 The Formal Conjectures Authors.
Modifications Copyright 2026 Eonwoo Yoo.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib.Algebra.MonoidAlgebra.Defs
public import Mathlib.GroupTheory.DedekindFinite

@[expose] public section

/-!
# Kaplansky's Direct Finiteness Theorem in Characteristic Zero

For every field $K$ of characteristic zero and every group $G$, the group algebra $K[G]$ is
directly (Dedekind) finite: $ab = 1 \implies ba = 1$.

This theorem was proved by Irving Kaplansky (1969, *Fields and Rings*) over $\mathbb{C}$ using
Hilbert-space / von Neumann trace methods and extended to arbitrary characteristic-zero fields by
specialization (Montgomery, 1969).

This file reproduces `Kaplansky.direct_finiteness_conjecture.variants.char_zero` verbatim in
namespace, universe parameters, and type from `google-deepmind/formal-conjectures`
(`FormalConjectures/Wikipedia/Kaplansky.lean`).

*References:*
- I. Kaplansky, *Fields and Rings*, Chicago Lectures in Mathematics, University of Chicago Press,
  1969.
- M. S. Montgomery, *Left and right inverses in group algebras*, Bull. Amer. Math. Soc. **75**
  (1969), 539–540, https://doi.org/10.1090/S0002-9904-1969-12235-4.
- D. S. Passman, *The Algebraic Structure of Group Rings*, Wiley-Interscience, 1977.
-/

namespace Kaplansky

/-- Kaplansky proved the direct finiteness conjecture for fields of characteristic zero. -/
theorem direct_finiteness_conjecture.variants.char_zero (K : Type*) [Field K] [CharZero K]
    (G : Type*) [Group G] : IsDedekindFiniteMonoid (MonoidAlgebra K G) := by
  sorry

end Kaplansky
