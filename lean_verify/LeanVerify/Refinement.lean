import LeanVerify.Correctness
namespace LeanVerify
def drew_weissman_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (drew_weissman_aiDisburse drew_weissman_aiInitReserve 7 200).isSome = true := by decide
example : drew_weissman_aiDisburse drew_weissman_aiInitReserve 9 200 = none := by decide
example : drew_weissman_aiDisburse drew_weissman_aiInitReserve 7 600 = none := by decide
end LeanVerify
