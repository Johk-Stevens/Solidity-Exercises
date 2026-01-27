// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract RevertWithError {
    function main() external pure {
        assembly {
            // revert the function with an error of type `Error(string)`
            // use "RevertRevert" as error message
            // Hint: The error type is a predefined four bytes. See https://www.rareskills.io/post/try-catch-solidity
            let ptr := mload(0x40)
            mstore(ptr, 0x08c379a000000000000000000000000000000000000000000000000000000000) // Function selector for Error(string)
            mstore(add(ptr, 4), 0x20) // Offset to the string
            mstore(add(ptr, 36), 12) // Length of the string "RevertRevert"
            mstore(add(ptr, 68), "RevertRevert") // The string "RevertRevert"
            revert(ptr, 100) // Revert with the error data
        }
    }
}
