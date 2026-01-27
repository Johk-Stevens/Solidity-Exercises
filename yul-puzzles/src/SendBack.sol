// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract SendBack {

    fallback() external payable {
        assembly {
            // your code here
            // whatever amount of ether is sent to the contract, send it back to the sender
            // hint: use callvalue() to get the amount of ether sent to the contract
            let amount := callvalue()
            let sender := caller()
            let success := call(gas(), sender, amount, 0, 0, 0, 0)
            // check if the call was successful
            if iszero(success) {
                revert(0, 0)    
            }
        }
    }
}