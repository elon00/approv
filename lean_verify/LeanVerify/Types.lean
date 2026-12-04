-- Grounded in approv (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def approvUnitCostWei : Nat := 1
def approvMaxCap : Nat := 10000
def approvDecimals : Nat := 9
inductive ApprovErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
