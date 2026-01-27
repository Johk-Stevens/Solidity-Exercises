// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract WriteToDynamicArray {
    uint256[] writeHere;

    function main(uint256[] memory x) external {
        assembly {
            // your code here
            // store the values in the DYNAMIC array `x` in the storage variable `writeHere`
            // Hint: https://www.rareskills.io/post/solidity-dynamic
            let len := mload(x)
            sstore(writeHere.slot, len)
            mstore(0x00, writeHere.slot)
            let dataSlot := keccak256(0x00, 0x20)
            for {let i := 0} lt(i, len) {i := add(i, 1)} {
                sstore(add(dataSlot, i), mload(add(32, add(x, mul(i,32)))))
            }
            
        }
    }

    function getter() external view returns (uint256[] memory) {
        return writeHere;
    }
}
