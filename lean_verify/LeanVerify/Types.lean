-- Grounded in deltax (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def deltaxUnitCostWei : Nat := 1
def deltaxMaxCap : Nat := 10000
def deltaxDecimals : Nat := 9
inductive DeltaxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
