import LeanVerify.State
namespace LeanVerify
def purkinje_pattern_arbiterMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * purkinje_pattern_arbiterUnitCostWei then none
  else if st.totalSupply + amount > purkinje_pattern_arbiterMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def purkinje_pattern_arbiterAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
