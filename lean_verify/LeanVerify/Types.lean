-- Grounded in balanc (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def balancUnitCostWei : Nat := 1
def balancMaxCap : Nat := 10000
def balancDecimals : Nat := 9
inductive BalancErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
