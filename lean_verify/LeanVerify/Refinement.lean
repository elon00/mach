import LeanVerify.Correctness
namespace LeanVerify
def machInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (machMint machInit 2 (2 * machUnitCostWei)).isSome = true := by decide
example : machMint { machInit with locked := 2 } 1 machUnitCostWei = none := by decide
example : machAcceptOwner machInit 0 = none := by decide
end LeanVerify
