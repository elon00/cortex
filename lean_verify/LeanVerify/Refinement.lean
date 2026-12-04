import LeanVerify.Correctness
namespace LeanVerify
def cortexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cortexMint cortexInit 2 (2 * cortexUnitCostWei)).isSome = true := by decide
example : cortexMint { cortexInit with locked := 2 } 1 cortexUnitCostWei = none := by decide
example : cortexAcceptOwner cortexInit 0 = none := by decide
end LeanVerify
