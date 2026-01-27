// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract KeccakFirstCalldata {
    function main(uint256, uint256, uint256) external pure returns (bytes32) {
        assembly {
            // your code here
            // return the keccak hash of the FRIST argument in the calldata
            // Hint: use keccak256(offset, size)
            // Hint: don't forget to account for the offset
            // read this article for hints: https://www.rareskills.io/post/abi-encoding
            let x := calldataload(4) // first argument starts at offset 4
            let ptr := mload(0x40) // get free memory pointer
            mstore(ptr, x)
            let result := keccak256(ptr, 0x20)
            mstore(0x00, result)    
            return(0x00, 0x20)  
        }
    }
}
