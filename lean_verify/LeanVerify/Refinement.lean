import LeanVerify.Correctness
namespace LeanVerify
def pqc_projectInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pqc_projectMint pqc_projectInit 2 (2 * pqc_projectUnitCostWei)).isSome = true := by decide
example : pqc_projectMint { pqc_projectInit with locked := 2 } 1 pqc_projectUnitCostWei = none := by decide
example : pqc_projectAcceptOwner pqc_projectInit 0 = none := by decide
end LeanVerify
