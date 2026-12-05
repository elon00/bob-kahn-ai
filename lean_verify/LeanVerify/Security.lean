import LeanVerify.Invariants
namespace LeanVerify
theorem bob_kahn_ai_curve_price_nonzero (supply : Nat) :
    bob_kahn_aiCurvePrice supply > 0 := by
  unfold bob_kahn_aiCurvePrice bob_kahn_aiInitialPrice
  omega

theorem bob_kahn_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : bob_kahn_aiDisburse st caller amt = none := by
  simp [bob_kahn_aiDisburse, hAuth]

theorem bob_kahn_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : bob_kahn_aiDisburse st caller amt = none := by
  unfold bob_kahn_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
