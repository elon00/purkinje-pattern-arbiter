import LeanVerify.Security
namespace LeanVerify
theorem purkinje_pattern_arbiter_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : purkinje_pattern_arbiterMint st amt val = some st') :
    st'.totalSupply <= purkinje_pattern_arbiterMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold purkinje_pattern_arbiterMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem purkinje_pattern_arbiter_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : purkinje_pattern_arbiterMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold purkinje_pattern_arbiterMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
