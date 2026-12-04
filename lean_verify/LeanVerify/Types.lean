-- Grounded in accord (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def accordUnitCostWei : Nat := 100000
def accordMaxCap : Nat := 10000
def accordDecimals : Nat := 9
inductive AccordErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
