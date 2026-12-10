/-
Property definitions for Babel's Topology.

The project uses ZFC as its mathematical foundation.
Definitions will be added here by the author.
-/

import Mathlib.Topology.Separation.Regular

namespace Babel

  /-- `T₀/` corresponds to `T0 X`. -/
  abbrev T0 (X : Type*) [TopologicalSpace X] : Prop := T0Space X

  /-- `T₁/` corresponds to `T1 X`. -/
  abbrev T1 (X : Type*) [TopologicalSpace X] : Prop := T1Space X

  /-- `T₂/` corresponds to `T2 X`. -/
  abbrev T2 (X : Type*) [TopologicalSpace X] : Prop := T2Space X

  /-- `T₃/` corresponds to `T3 X`. Following *Counterexamples in Topology*,
  `T3 X` means `RegularSpace X` without an additional `T0Space X` assumption. -/
  abbrev T3 (X : Type*) [TopologicalSpace X] : Prop := RegularSpace X

end Babel
