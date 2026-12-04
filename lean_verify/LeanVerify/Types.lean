-- Grounded in boulev (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def boulevUnitCostWei : Nat := 1
def boulevMaxCap : Nat := 10000
def boulevDecimals : Nat := 9
inductive BoulevErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
