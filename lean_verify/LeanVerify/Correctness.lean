import LeanVerify.Security
namespace LeanVerify
theorem einstein_rosen_wormhole_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : einstein_rosen_wormholeMint st amt val = some st') :
    st'.totalSupply <= einstein_rosen_wormholeMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold einstein_rosen_wormholeMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem einstein_rosen_wormhole_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : einstein_rosen_wormholeMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold einstein_rosen_wormholeMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
