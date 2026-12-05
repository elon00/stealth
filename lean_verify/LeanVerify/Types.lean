-- Grounded in stealth (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stealthUnitCostWei : Nat := 1
def stealthMaxCap : Nat := 10000
def stealthDecimals : Nat := 9
inductive StealthErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
