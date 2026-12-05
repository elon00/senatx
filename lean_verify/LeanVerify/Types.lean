-- Grounded in senatx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def senatxUnitCostWei : Nat := 1
def senatxMaxCap : Nat := 10000
def senatxDecimals : Nat := 9
inductive SenatxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
