import LeanVerify.Correctness
namespace LeanVerify
def healInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (healMint healInit 2 (2 * healUnitCostWei)).isSome = true := by decide
example : healMint { healInit with locked := 2 } 1 healUnitCostWei = none := by decide
example : healAcceptOwner healInit 0 = none := by decide
end LeanVerify
