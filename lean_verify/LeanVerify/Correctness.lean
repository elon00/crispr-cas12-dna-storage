import LeanVerify.Security
namespace LeanVerify
theorem crispr_cas12_dna_storage_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : crispr_cas12_dna_storageMint st amt val = some st') :
    st'.totalSupply <= crispr_cas12_dna_storageMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold crispr_cas12_dna_storageMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem crispr_cas12_dna_storage_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : crispr_cas12_dna_storageMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold crispr_cas12_dna_storageMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
