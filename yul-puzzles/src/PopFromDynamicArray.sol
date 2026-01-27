// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract PopFromDynamicArray {
    uint256[] popFromMe = [23, 4, 19, 3, 44, 88];

    function main() external {
        assembly {
            // your code here
            // pop the last element from the dynamic array `popFromMe`
            // dont forget to clean the popped element's slot.
            // Hint: https://www.rareskills.io/post/solidity-dynamic
            let arraySlot := popFromMe.slot
            let arrayLength := sload(arraySlot)
            let firstElementSlot := keccak256(arraySlot, 0x20)
            let lastElementSlot := add(firstElementSlot, sub(arrayLength, 1))
            sstore(lastElementSlot, 0)
            sstore(arraySlot, sub(arrayLength, 1))

        }
    }

    function getter() external view returns (uint256[] memory) {
        return popFromMe;
    }

    function lastElementSlotValue(bytes32 s) external view returns (uint256 r) {
        assembly {
            r := sload(s)
        }
    }
}
