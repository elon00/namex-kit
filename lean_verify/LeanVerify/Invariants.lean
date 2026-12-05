import LeanVerify.Transitions
namespace LeanVerify
def namex_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= namex_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
