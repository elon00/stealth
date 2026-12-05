import LeanVerify.Correctness
namespace LeanVerify
def stealthInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stealthMint stealthInit 2 (2 * stealthUnitCostWei)).isSome = true := by decide
example : stealthMint { stealthInit with locked := 2 } 1 stealthUnitCostWei = none := by decide
example : stealthAcceptOwner stealthInit 0 = none := by decide
end LeanVerify
