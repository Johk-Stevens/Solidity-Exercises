// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract Approve {
    // emit these
    function main(address token, uint256 amount) external {
        assembly {
            // your code here
            // approve "token" to spend "amount"
            // hint: approve has function selector 0x095ea7b3 and signature "approve(address,uint256)"
            let ptr := mload(0x40) // get free memory pointer
            mstore(ptr, shl(224, 0x095ea7b3)) // store function selector
            mstore(add(ptr, 4), token) // store first argument
            mstore(add(ptr, 36), amount) // store second argument
            let success := call(gas(), token, 0, ptr, 68, 0, 0)
            // check if the call was successful
            if iszero(success) {
                revert(0, 0)
            }
       }
    }
}

