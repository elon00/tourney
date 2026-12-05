import LeanVerify.Correctness
namespace LeanVerify
def tourneyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tourneyMint tourneyInit 2 (2 * tourneyUnitCostWei)).isSome = true := by decide
example : tourneyMint { tourneyInit with locked := 2 } 1 tourneyUnitCostWei = none := by decide
example : tourneyAcceptOwner tourneyInit 0 = none := by decide
end LeanVerify
