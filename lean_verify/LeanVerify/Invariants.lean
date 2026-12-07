import LeanVerify.Transitions
namespace LeanVerify
def spintronic_mram_registerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spintronic_mram_registerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
