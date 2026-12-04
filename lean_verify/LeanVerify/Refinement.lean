import LeanVerify.Correctness
namespace LeanVerify
def rhenInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rhenMint rhenInit 2 (2 * rhenUnitCostWei)).isSome = true := by decide
example : rhenMint { rhenInit with locked := 2 } 1 rhenUnitCostWei = none := by decide
example : rhenAcceptOwner rhenInit 0 = none := by decide
end LeanVerify
