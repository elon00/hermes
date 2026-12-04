-- Grounded in hermes (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hermesUnitCostWei : Nat := 100000
def hermesMaxCap : Nat := 10000
def hermesDecimals : Nat := 18
inductive HermesErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
