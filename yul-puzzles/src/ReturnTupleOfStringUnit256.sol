// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract ReturnTupleOfStringUnit256 {
    function main() external pure returns (string memory, uint256) {
        assembly {
            // your code here
            // return the tuple of (string and uint256): ("RareSkills", 420)
            let str:= "RareSkills"
            let strLen:= 10
            let num:= 420
            let ptr:= mload(0x40)
            // Store offset to string data
            mstore(ptr, 0x40)
            // Store uint256, static variable
            mstore(add(ptr, 0x20), num)
            // Store string length
            mstore(add(ptr, 0x40), strLen)
            // Store string data
            mstore(add(ptr, 0x60), str)
            return(ptr, 0x80)
        }
    }
}
