// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract WriteToDoubleMapping {
    mapping(address user => mapping(address token => uint256 value)) public balances;

    function main(address user, address token, uint256 value) external {
        assembly {
            // your code here
            // set the `value` for a `user` and a `token`
            // Hint: https://www.rareskills.io/post/solidity-dynamic
            let ptr := mload(0x40)
            mstore(ptr, user)
            mstore(add(ptr, 32), balances.slot)
            let intermediateHash := keccak256(ptr, 0x40)
            mstore(ptr, token)
            mstore(add(ptr, 32), intermediateHash)
            let finalHash := keccak256(ptr, 0x40)
            sstore(finalHash, value)
        }
    }
}
