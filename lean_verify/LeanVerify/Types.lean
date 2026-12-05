-- Grounded in velox (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def veloxUnitCostWei : Nat := 100000
def veloxMaxCap : Nat := 10000
def veloxDecimals : Nat := 18
inductive VeloxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
