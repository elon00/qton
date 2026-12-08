-- Grounded in qton (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, tests/reality_check_harness.py)
namespace LeanVerify
def qtonUnitCostWei : Nat := 100000
def qtonMaxCap : Nat := 10000
def qtonDecimals : Nat := 18
inductive QtonErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
