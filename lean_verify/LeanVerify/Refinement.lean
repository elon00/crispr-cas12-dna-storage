import LeanVerify.Correctness
namespace LeanVerify
def crispr_cas12_dna_storageInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (crispr_cas12_dna_storageMint crispr_cas12_dna_storageInit 2 (2 * crispr_cas12_dna_storageUnitCostWei)).isSome = true := by decide
example : crispr_cas12_dna_storageMint { crispr_cas12_dna_storageInit with locked := 2 } 1 crispr_cas12_dna_storageUnitCostWei = none := by decide
example : crispr_cas12_dna_storageAcceptOwner crispr_cas12_dna_storageInit 0 = none := by decide
end LeanVerify
