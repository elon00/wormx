-- Grounded in wormx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wormxUnitCostWei : Nat := 1
def wormxMaxCap : Nat := 10000
def wormxDecimals : Nat := 9
inductive WormxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
