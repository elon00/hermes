import LeanVerify.Transitions
namespace LeanVerify
def hermesSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hermesMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
