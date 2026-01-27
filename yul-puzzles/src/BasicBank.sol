// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract BasicBank {
    // emit these
    event Deposit(address indexed depositor, uint256 amount);
    event Withdraw(address indexed withdrawer, uint256 amount);

    error InsufficientBalance();

    mapping(address => uint256) public balances;

    function deposit() external payable {
        bytes32 depositSelector = Deposit.selector;
        assembly {
            // emit Deposit(msg.sender, msg.value)
            // increment the balance of the msg.sender by msg.value
            let sender := caller()
            let value := callvalue()
            // increase balances[sender] by value
            let ptr:= mload(0x40) // get free memory pointer
            mstore(ptr, sender) // store the key
            mstore(add(ptr, 0x20), balances.slot) // store the slot
            let hash := keccak256(ptr, 0x40) // compute the storage slot
            let currentBalance := sload(hash) // load current balance
            let newBalance := add(currentBalance, value) // compute new balance
            sstore(hash, newBalance) // store new balance
            // emit the event
            mstore(0x00, value)
            log2(0x00, 0x20, depositSelector, sender)
        }
    }

    function withdraw(uint256 amount) external returns (uint256 bal) {
        bytes32 withdrawSelector = Withdraw.selector;
        bytes4 insufficientBalanceSelector = InsufficientBalance.selector;
        assembly {
            // emit Withdraw(msg.sender, amount)
            // if the balance is less than amount, revert InsufficientBalance()
            // decrement the balance of the msg.sender by amount
            // send the amount to the msg.sender
            let sender := caller()
            // load balances[sender]
            let ptr:= mload(0x40) // get free memory pointer
            mstore(ptr, sender)
            mstore(add(ptr, 0x20), balances.slot)
            let hash := keccak256(ptr, 0x40)
            let currentBalance := sload(hash)
            // check if currentBalance < amount
            if lt(currentBalance, amount) {
                // revert InsufficientBalance()
                mstore(0x00, insufficientBalanceSelector)
                revert(0x00, 0x04)
            }
            // decrement balance
            bal := sub(currentBalance, amount)
            sstore(hash, bal)
            // send amount to sender
            let success := call(gas(), sender, amount, 0, 0, 0, 0)
            // check if the call was successful
            if iszero(success) {
                revert(0, 0)    
            }
            // emit the event
            mstore(0x00, amount)
            log2(0x00, 0x20, withdrawSelector, sender)
        }
    }
}

