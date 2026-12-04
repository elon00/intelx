import LeanVerify.Correctness
namespace LeanVerify
def intelxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (intelxMint intelxInit 2 (2 * intelxUnitCostWei)).isSome = true := by decide
example : intelxMint { intelxInit with locked := 2 } 1 intelxUnitCostWei = none := by decide
example : intelxAcceptOwner intelxInit 0 = none := by decide
end LeanVerify
