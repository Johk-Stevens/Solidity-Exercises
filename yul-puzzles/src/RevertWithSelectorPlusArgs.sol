// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract RevertWithSelectorPlusArgs {
    error RevertData(uint256); // selector: 0xae412287

    function main(uint256 x) external pure {
        assembly {
            // your code here
            // revert custom error with x parameter
            // Hint: concatenate selector and x by storing them
            // adjacent to each other in memory
            let ptr := mload(0x40) // get free memory pointer
            mstore(ptr, 0xae41228700000000000000000000000000000000000000000000000000000000)
            mstore(add(ptr, 4), x)
            revert(ptr, 36) // 4 bytes for selector + 32 bytes for uint256
        }
    }
}
