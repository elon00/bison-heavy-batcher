import LeanVerify.Transitions
namespace LeanVerify
def bison_heavy_batcherSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bison_heavy_batcherMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
