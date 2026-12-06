-- Grounded in crispr-cas12-dna-storage (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def crispr_cas12_dna_storageUnitCostWei : Nat := 100000
def crispr_cas12_dna_storageMaxCap : Nat := 10000
def crispr_cas12_dna_storageDecimals : Nat := 18
inductive CrisprCas12DnaStorageErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
