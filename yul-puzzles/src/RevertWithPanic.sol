// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract RevertWithPanic {
    function main() external pure {
        bytes32 panicSelector = bytes4(keccak256("Panic(uint256)"));
        assembly {
            // your code here
            // revert the function with an error of type `Panic(uint256)`
            // use "0x01" as error code
            // Hint: The error type is built-in and cannot be re-defined. See https://www.rareskills.io/post/try-catch-solidity
            let ptr := mload(0x40)
            mstore(ptr, panicSelector)
            mstore(add(ptr, 0x04), 0x01)
            revert(ptr, 0x24)
        }
    }
}
