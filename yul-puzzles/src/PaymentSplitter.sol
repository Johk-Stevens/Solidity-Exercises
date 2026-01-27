// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract PaymentSplitter {

    function main(address[] calldata recipients) external payable {
        assembly {
            // your code here
            // send the entire contract balance to the recipients
            // each recipient gets balance / recipients.length
            let totalRecipients := recipients.length // get the length of the recipients array
            let amountPerRecipient := div(selfbalance(), totalRecipients)
            for {let i := 0} lt(i, totalRecipients) {i := add(i, 1)} {
                let recipient := calldataload(add(recipients.offset, mul(i, 0x20))) // .offset points to the first element 
                let success := call(gas(), recipient, amountPerRecipient, 0, 0, 0, 0)
                // check if the call was successful
                if iszero(success) {
                    revert(0, 0)
                }
            }
        }
    }
}