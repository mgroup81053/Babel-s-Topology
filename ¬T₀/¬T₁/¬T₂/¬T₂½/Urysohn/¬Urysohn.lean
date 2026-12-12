import Definitions

namespace Babel

  /-- Main theorem of `¬T₀/¬T₁/¬T₂/¬T₂½/Urysohn/¬Urysohn.lean`. -/
  theorem «not_Urysohn_of_not_T₂½» {X : Type*} [TopologicalSpace X]
      (h₂₅ : ¬ T25 X) : ¬ Urysohn X := by
    intro h
    apply h₂₅
    constructor
    intro a b hab
    obtain ⟨f, hf, ha, hb⟩ := h a b hab

    obtain ⟨p, hp, hp'⟩ := exists_between (zero_lt_one : (0 : ℝ) < 1)
    obtain ⟨q, hpq, hq⟩ := exists_between hp'

    let g : X → ℝ := fun x => (f x : ℝ)
    have hg : Continuous g := continuous_subtype_val.comp hf

    let Ua := g ⁻¹' Set.Iio p
    let Ub := g ⁻¹' Set.Ioi q

    have hUa : IsOpen Ua := isOpen_Iio.preimage hg
    have hUb : IsOpen Ub := isOpen_Ioi.preimage hg

    have ha' : a ∈ Ua := by
      change (f a : ℝ) < p
      simpa [ha] using hp
    have hb' : b ∈ Ub := by
      change q < (f b : ℝ)
      simpa [hb] using hq

    have hca : closure Ua ⊆ g ⁻¹' Set.Iic p := by
      apply closure_minimal _ (isClosed_Iic.preimage hg)
      intro x hx
      change g x < p at hx
      change g x ≤ p
      exact le_of_lt hx

    have hcb : closure Ub ⊆ g ⁻¹' Set.Ici q := by
      apply closure_minimal _ (isClosed_Ici.preimage hg)
      intro x hx
      change q < g x at hx
      change q ≤ g x
      exact le_of_lt hx

    have hd : Disjoint (closure Ua) (closure Ub) := by
      apply Set.disjoint_left.mpr
      intro x hxa hxb
      exact hpq.not_ge (le_trans (hcb hxb) (hca hxa))

    exact Filter.disjoint_iff.mpr
      ⟨closure Ua, Filter.mem_lift' (hUa.mem_nhds ha'),
       closure Ub, Filter.mem_lift' (hUb.mem_nhds hb'), hd⟩

end Babel
