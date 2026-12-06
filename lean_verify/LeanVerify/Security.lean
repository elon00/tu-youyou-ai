import LeanVerify.Invariants
namespace LeanVerify
theorem tu_youyou_ai_curve_price_nonzero (supply : Nat) :
    tu_youyou_aiCurvePrice supply > 0 := by
  unfold tu_youyou_aiCurvePrice tu_youyou_aiInitialPrice
  omega

theorem tu_youyou_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : tu_youyou_aiDisburse st caller amt = none := by
  simp [tu_youyou_aiDisburse, hAuth]

theorem tu_youyou_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : tu_youyou_aiDisburse st caller amt = none := by
  unfold tu_youyou_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
