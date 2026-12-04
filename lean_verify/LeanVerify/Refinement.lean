import LeanVerify.Correctness
namespace LeanVerify
def florinInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (florinMint florinInit 2 (2 * florinUnitCostWei)).isSome = true := by decide
example : florinMint { florinInit with locked := 2 } 1 florinUnitCostWei = none := by decide
example : florinAcceptOwner florinInit 0 = none := by decide
end LeanVerify
