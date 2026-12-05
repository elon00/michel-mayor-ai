import LeanVerify.Invariants
namespace LeanVerify
theorem michel_mayor_ai_curve_price_nonzero (supply : Nat) :
    michel_mayor_aiCurvePrice supply > 0 := by
  unfold michel_mayor_aiCurvePrice michel_mayor_aiInitialPrice
  omega

theorem michel_mayor_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : michel_mayor_aiDisburse st caller amt = none := by
  simp [michel_mayor_aiDisburse, hAuth]

theorem michel_mayor_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : michel_mayor_aiDisburse st caller amt = none := by
  unfold michel_mayor_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
