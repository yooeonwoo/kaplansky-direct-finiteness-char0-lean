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

public import KaplanskyDF

@[expose] public section

/-!
# Proved Solution

Supplies a complete, sorry-free, universe-polymorphic Lean 4 proof of
`Kaplansky.direct_finiteness_conjecture.variants.char_zero` matching `Challenge.lean` verbatim and
using only the three standard Lean axioms (`propext`, `Quot.sound`, `Classical.choice`).
-/

namespace Kaplansky

theorem direct_finiteness_conjecture.variants.char_zero (K : Type*) [Field K] [CharZero K]
    (G : Type*) [Group G] : IsDedekindFiniteMonoid (MonoidAlgebra K G) :=
  KaplanskyDF.direct_finiteness_char_zero K G

end Kaplansky
