import LeanVerify.Correctness
namespace LeanVerify
def balancInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (balancMint balancInit 2 (2 * balancUnitCostWei)).isSome = true := by decide
example : balancMint { balancInit with locked := 2 } 1 balancUnitCostWei = none := by decide
example : balancAcceptOwner balancInit 0 = none := by decide
end LeanVerify
