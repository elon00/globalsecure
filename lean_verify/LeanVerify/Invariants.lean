import LeanVerify.Transitions
namespace LeanVerify
def globalsecureSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= globalsecureMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
