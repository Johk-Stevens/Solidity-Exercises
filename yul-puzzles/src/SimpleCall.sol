// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract SimpleCall {

    function main(address t) external payable {
        assembly {
            // your code here
            // call "t.foo()"
            // hint: "foo()" has function selector 0xc2985578
            let ptr := mload(0x40) // get free memory pointer
            mstore(ptr, shl(224, 0xc2985578)) // store function selector
            let success := call(gas(), t, 0, ptr, 4, 0, 0)
            // check if the call was successful
            if iszero(success) {
                revert(0, 0)    
            }
       }
    }
}