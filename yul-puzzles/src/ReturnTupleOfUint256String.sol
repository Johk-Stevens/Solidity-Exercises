// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract ReturnTupleOfUint256String {
    function main() external pure returns (uint256, string memory) {
        assembly {
            // your code here
            // return the tuple of (uint256 and string): (420, "RareSkills")
            let str := "RareSkills"
            let strLen := 10
            let num := 420
            let ptr := mload(0x40)
            // Store uint256, static goes first
            mstore(ptr, num)
            // Store offset to string data
            mstore(add(ptr, 0x20), 0x40)
            // Store string length
            mstore(add(ptr, 0x40), strLen)
            // Store string data
            mstore(add(ptr, 0x60), str)
            return(ptr, 0x80)
        }
    }
}
