-- Grounded in moly (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def molyUnitCostWei : Nat := 1
def molyMaxCap : Nat := 10000
def molyDecimals : Nat := 9
inductive MolyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
