-- Grounded in intelx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def intelxUnitCostWei : Nat := 1
def intelxMaxCap : Nat := 10000
def intelxDecimals : Nat := 9
inductive IntelxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
