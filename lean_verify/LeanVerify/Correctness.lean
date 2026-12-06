import LeanVerify.Security
namespace LeanVerify
theorem bison_heavy_batcher_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : bison_heavy_batcherMint st amt val = some st') :
    st'.totalSupply <= bison_heavy_batcherMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold bison_heavy_batcherMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem bison_heavy_batcher_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : bison_heavy_batcherMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold bison_heavy_batcherMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
