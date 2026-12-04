import LeanVerify.Security
namespace LeanVerify
theorem pqc_project_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : pqc_projectMint st amt val = some st') :
    st'.totalSupply <= pqc_projectMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold pqc_projectMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem pqc_project_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : pqc_projectMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold pqc_projectMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
