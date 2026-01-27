// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract ReturnTupleOfString {
    function main() external pure returns (string memory, string memory) {
        assembly {
            // your code here
            // return the tuple of string: ("Hello", "RareSkills")
            let ptr := mload(0x40)  
            //first string offset
            mstore(ptr, 0x40)
            //second string offset
            mstore(add(ptr, 0x20), 0x80)    
            //first string length
            mstore(add(ptr, 0x40), 5)
            //first string data
            let str1 := "Hello"
            mstore(add(ptr, 0x60), str1)
            //second string length
            mstore(add(ptr, 0x80), 10)
            //second string data
            let str2 := "RareSkills"
            mstore(add(ptr, 0xa0), str2)
            return (ptr, 0xc0)
        }
    }
}
