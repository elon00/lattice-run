import LeanVerify.Transitions
namespace LeanVerify
def lattice_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lattice_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
