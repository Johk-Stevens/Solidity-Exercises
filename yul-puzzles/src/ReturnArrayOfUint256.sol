// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract ReturnArrayOfUint256 {
    function main(uint256 a, uint256 b, uint256 c) external pure returns (uint256[] memory) {
        assembly {
            // your code here
            // return an array of [a,b,c]
            let ptr := mload(0x40)         // Get free memory pointer
            mstore(ptr, 0x20)                 // Store offset to the array data
            mstore(add(ptr, 0x20), 3)      // Store length of the array
            
            mstore(add(ptr, 0x40), a)      // Store first element
            mstore(add(ptr, 0x60), b)      // Store second element
            mstore(add(ptr, 0x80), c)      // Store third element
            
            return (ptr, 0xa0)            // Return the array (length + 3 elements)
        }
    }
}
