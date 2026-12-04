import LeanVerify.Correctness
namespace LeanVerify
def orionxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (orionxMint orionxInit 2 (2 * orionxUnitCostWei)).isSome = true := by decide
example : orionxMint { orionxInit with locked := 2 } 1 orionxUnitCostWei = none := by decide
example : orionxAcceptOwner orionxInit 0 = none := by decide
end LeanVerify
