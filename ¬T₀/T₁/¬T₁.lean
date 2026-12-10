import Definitions

namespace Babel

  /-- Main theorem of `¬T₀/T₁/¬T₁.lean`. -/
  theorem not_t1_of_not_t0 {X : Type*} [TopologicalSpace X]
      (h₀ : ¬ T0 X) : ¬ T1 X :=
    fun h₁ => h₀ (@T1Space.t0Space X _ h₁)

end Babel
