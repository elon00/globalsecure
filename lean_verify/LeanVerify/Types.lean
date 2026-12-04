-- Grounded in globalsecure (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def globalsecureUnitCostWei : Nat := 100000
def globalsecureMaxCap : Nat := 10000
def globalsecureDecimals : Nat := 18
inductive GlobalsecureErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
