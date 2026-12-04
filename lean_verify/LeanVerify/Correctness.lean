import LeanVerify.Security
namespace LeanVerify
theorem moly_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : molyMint st amt val = some st') :
    st'.totalSupply <= molyMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold molyMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem moly_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : molyMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold molyMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
