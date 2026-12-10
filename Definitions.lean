/-
Property definitions for Babel's Topology.

The project uses ZFC as its mathematical foundation.
Definitions will be added here by the author.
-/

import Mathlib.Topology.Separation.Regular
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.GDelta

namespace Babel

  /-- `T₀/` corresponds to `T0 X`. -/
  abbrev T0 (X : Type*) [TopologicalSpace X] : Prop := T0Space X

  /-- `T₁/` corresponds to `T1 X`. -/
  abbrev T1 (X : Type*) [TopologicalSpace X] : Prop := T1Space X

  /-- `T₂/` corresponds to `T2 X`. -/
  abbrev T2 (X : Type*) [TopologicalSpace X] : Prop := T2Space X

  /-- `T₂½/` corresponds to `T25 X`. -/
  abbrev T25 (X : Type*) [TopologicalSpace X] : Prop := T25Space X

  /-- `Urysohn/` corresponds to `Urysohn X` in the sense of *Counterexamples in Topology*. -/
  def Urysohn (X : Type*) [TopologicalSpace X] : Prop :=
    ∀ a b : X, a ≠ b →
      ∃ f : X → unitInterval, Continuous f ∧ f a = 0 ∧ f b = 1

  /-- `T₃/` corresponds to `T3 X`. Following *Counterexamples in Topology*,
  `T3 X` means `RegularSpace X` without an additional `T0Space X` assumption. -/
  abbrev T3 (X : Type*) [TopologicalSpace X] : Prop := RegularSpace X

  /-- `T₃½/` corresponds to `T35 X`. Following *Counterexamples in Topology*,
  `T35 X` means `CompletelyRegularSpace X` without an additional `T0Space X` assumption. -/
  abbrev T35 (X : Type*) [TopologicalSpace X] : Prop := CompletelyRegularSpace X

  /-- `T₄/` corresponds to `T4 X`. Following *Counterexamples in Topology*,
  `T4 X` means `NormalSpace X` without an additional `T1Space X` assumption. -/
  abbrev T4 (X : Type*) [TopologicalSpace X] : Prop := NormalSpace X

  /-- `T₅/` corresponds to `T5 X`. Following *Counterexamples in Topology*,
  `T5 X` means `CompletelyNormalSpace X` without an additional `T1Space X` assumption. -/
  abbrev T5 (X : Type*) [TopologicalSpace X] : Prop := CompletelyNormalSpace X

  /-- `perfectly T₄/` corresponds to `PerfectlyT4 X`. -/
  abbrev PerfectlyT4 (X : Type*) [TopologicalSpace X] : Prop := PerfectlyNormalSpace X

end Babel
