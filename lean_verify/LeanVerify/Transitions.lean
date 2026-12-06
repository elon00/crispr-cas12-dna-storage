import LeanVerify.State
namespace LeanVerify
def crispr_cas12_dna_storageMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * crispr_cas12_dna_storageUnitCostWei then none
  else if st.totalSupply + amount > crispr_cas12_dna_storageMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def crispr_cas12_dna_storageAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
