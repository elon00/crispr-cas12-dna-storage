import LeanVerify.Invariants
namespace LeanVerify
theorem crispr_cas12_dna_storage_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : crispr_cas12_dna_storageMint st amt val = none := by
  simp [crispr_cas12_dna_storageMint, hLock]

theorem crispr_cas12_dna_storage_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * crispr_cas12_dna_storageUnitCostWei) : crispr_cas12_dna_storageMint st amt val = none := by
  unfold crispr_cas12_dna_storageMint
  simp [Nat.not_le_of_lt hUnder]

theorem crispr_cas12_dna_storage_zero_owner_rejected (st : ContractState) :
    crispr_cas12_dna_storageAcceptOwner st 0 = none := by
  simp [crispr_cas12_dna_storageAcceptOwner]
end LeanVerify
