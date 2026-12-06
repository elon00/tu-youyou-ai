import LeanVerify.Transitions
namespace LeanVerify
def tu_youyou_aiCurvePrice (supply : Nat) : Nat :=
  tu_youyou_aiInitialPrice + tu_youyou_aiSlope * supply
end LeanVerify
