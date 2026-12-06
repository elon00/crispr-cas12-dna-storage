import LeanVerify.Transitions
namespace LeanVerify
def crispr_cas12_dna_storageSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= crispr_cas12_dna_storageMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
