// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract ReturnString {
    function main() external pure returns (string memory) {
        assembly {
            // your code here
            // return the exact string: `Hello, RareSkills`
            let str := "Hello, RareSkills"
            let len := 17 // length of the string
            let ptr := mload(0x40) // get free memory pointer
            mstore(ptr, 0x20)
            mstore(add(ptr, 0x20), len)
            mstore(add(ptr, 0x40), str)
            return(ptr, 0x60)
        }
    }
}
