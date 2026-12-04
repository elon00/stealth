import LeanVerify.Transitions
namespace LeanVerify
def stealthSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stealthMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
