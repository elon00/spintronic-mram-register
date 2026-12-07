-- Grounded in spintronic-mram-register (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spintronic_mram_registerUnitCostWei : Nat := 100000
def spintronic_mram_registerMaxCap : Nat := 10000
def spintronic_mram_registerDecimals : Nat := 18
inductive SpintronicMramRegisterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
