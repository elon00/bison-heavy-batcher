-- Grounded in bison-heavy-batcher (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bison_heavy_batcherUnitCostWei : Nat := 100000
def bison_heavy_batcherMaxCap : Nat := 10000
def bison_heavy_batcherDecimals : Nat := 18
inductive BisonHeavyBatcherErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
