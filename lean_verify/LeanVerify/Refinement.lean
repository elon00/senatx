import LeanVerify.Correctness
namespace LeanVerify
def senatxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (senatxMint senatxInit 2 (2 * senatxUnitCostWei)).isSome = true := by decide
example : senatxMint { senatxInit with locked := 2 } 1 senatxUnitCostWei = none := by decide
example : senatxAcceptOwner senatxInit 0 = none := by decide
end LeanVerify
