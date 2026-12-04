-- Grounded in orionx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def orionxUnitCostWei : Nat := 1
def orionxMaxCap : Nat := 10000
def orionxDecimals : Nat := 9
inductive OrionxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
