import LeanVerify.Invariants
namespace LeanVerify
theorem drew_weissman_ai_curve_price_nonzero (supply : Nat) :
    drew_weissman_aiCurvePrice supply > 0 := by
  unfold drew_weissman_aiCurvePrice drew_weissman_aiInitialPrice
  omega

theorem drew_weissman_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : drew_weissman_aiDisburse st caller amt = none := by
  simp [drew_weissman_aiDisburse, hAuth]

theorem drew_weissman_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : drew_weissman_aiDisburse st caller amt = none := by
  unfold drew_weissman_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
