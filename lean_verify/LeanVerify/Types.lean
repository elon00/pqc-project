-- Grounded in pqc-project (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def pqc_projectUnitCostWei : Nat := 100000
def pqc_projectMaxCap : Nat := 10000
def pqc_projectDecimals : Nat := 18
inductive PqcProjectErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
