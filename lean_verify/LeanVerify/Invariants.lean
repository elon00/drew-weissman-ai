import LeanVerify.Transitions
namespace LeanVerify
def drew_weissman_aiCurvePrice (supply : Nat) : Nat :=
  drew_weissman_aiInitialPrice + drew_weissman_aiSlope * supply
end LeanVerify
