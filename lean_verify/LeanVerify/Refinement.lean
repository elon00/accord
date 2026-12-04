import LeanVerify.Correctness
namespace LeanVerify
def accordInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (accordMint accordInit 2 (2 * accordUnitCostWei)).isSome = true := by decide
example : accordMint { accordInit with locked := 2 } 1 accordUnitCostWei = none := by decide
example : accordAcceptOwner accordInit 0 = none := by decide
end LeanVerify
