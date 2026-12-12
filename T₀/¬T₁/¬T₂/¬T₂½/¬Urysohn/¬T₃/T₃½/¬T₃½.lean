import Definitions

namespace Babel

  /-- Main theorem of `T₀/¬T₁/¬T₂/¬T₂½/¬Urysohn/¬T₃/T₃½/¬T₃½.lean`. -/
  theorem «not_T₃½_of_not_T₃» {X : Type*} [TopologicalSpace X]
      (h₃ : ¬ T3 X) : ¬ T35 X :=
    fun h₃₅ => h₃ (@CompletelyRegularSpace.instRegularSpace X _ h₃₅)

end Babel
