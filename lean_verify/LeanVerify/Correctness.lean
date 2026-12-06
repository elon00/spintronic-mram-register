import LeanVerify.Security
namespace LeanVerify
theorem spintronic_mram_register_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : spintronic_mram_registerMint st amt val = some st') :
    st'.totalSupply <= spintronic_mram_registerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold spintronic_mram_registerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem spintronic_mram_register_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : spintronic_mram_registerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold spintronic_mram_registerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
