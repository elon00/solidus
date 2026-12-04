-- Grounded in solidus (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def solidusUnitCostWei : Nat := 1
def solidusMaxCap : Nat := 10000
def solidusDecimals : Nat := 9
inductive SolidusErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
