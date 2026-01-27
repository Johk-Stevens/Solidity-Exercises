// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract ReadFromDoubleMapping {
    mapping(address user => mapping(address token => uint256)) public balances;

    function setValue(address user, address token, uint256 value) external {
        balances[user][token] = value;
    }

    function main(address user, address token) external view returns (uint256) {
        assembly {
            // your code here
            // read and return the `token` balance of `user` in the double mapping `balances`
            // Hint: https://www.rareskills.io/post/solidity-dynamic
            let ptr := mload(0x40)
            mstore(ptr, user)
            mstore(add(ptr, 32), balances.slot)
            let intermediateHash := keccak256(ptr, 64)
            mstore(ptr, token)
            mstore(add(ptr, 32), intermediateHash)
            let finalHash := keccak256(ptr, 64)
            let value := sload(finalHash)
            mstore(0x00, value)
            return (0x00, 32)
        }
    }
}
