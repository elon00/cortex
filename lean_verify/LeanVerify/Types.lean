-- Grounded in cortex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cortexUnitCostWei : Nat := 1
def cortexMaxCap : Nat := 10000
def cortexDecimals : Nat := 9
inductive CortexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
