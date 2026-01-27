// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract MaxOfArray {
    function main(uint256[] memory arr) external pure returns (uint256) {
        assembly {
            // your code here
            // return the maximum value in the array
            // revert if array is empty
            let len := mload(arr)
            if eq(len, 0) {revert(0, 0)}
            let max := mload(add(arr, 32))
            for {let i := 1} lt(i, len) {i := add(i, 1)} {
                let val := mload(add(arr, add(32, mul(i, 32))))
                if gt(val, max) {max := val}
            }
            mstore(0x00, max)
            return(0x00, 32)
            
        }
    }
}
