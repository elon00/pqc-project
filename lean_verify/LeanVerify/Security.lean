import LeanVerify.Invariants
namespace LeanVerify
theorem pqc_project_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pqc_projectMint st amt val = none := by
  simp [pqc_projectMint, hLock]

theorem pqc_project_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pqc_projectUnitCostWei) : pqc_projectMint st amt val = none := by
  unfold pqc_projectMint
  simp [Nat.not_le_of_lt hUnder]

theorem pqc_project_zero_owner_rejected (st : ContractState) :
    pqc_projectAcceptOwner st 0 = none := by
  simp [pqc_projectAcceptOwner]
end LeanVerify
