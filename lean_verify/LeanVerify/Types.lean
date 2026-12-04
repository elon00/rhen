-- Grounded in rhen (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rhenUnitCostWei : Nat := 1
def rhenMaxCap : Nat := 10000
def rhenDecimals : Nat := 9
inductive RhenErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
