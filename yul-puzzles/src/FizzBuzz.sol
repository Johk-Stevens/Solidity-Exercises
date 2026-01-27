// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract FizzBuzz {
    function main(uint256 num) external pure returns (string memory) {
        assembly {
            // your code here
            // if `num` is divisible by 3 return the word "fizz",
            // if divisible by 5 with the word "buzz",
            // if divisible by both 3 and 5 return the word "fizzbuzz",
            // else return an empty string "".

            // Assume `num` is greater than 0.
            if eq(mod(num, 15), 0) {
                let str := "fizzbuzz"
                let len := 8
                let ptr := mload(0x40)
                mstore(ptr, 0x20)
                mstore(add(ptr, 0x20), len)
                mstore(add(ptr, 0x40), str)
                return(ptr, 0x60)
            }
            if eq(mod(num, 3), 0) {
                let str := "fizz"
                let len := 4
                let ptr := mload(0x40)
                mstore(ptr, 0x20)
                mstore(add(ptr, 0x20), len)
                mstore(add(ptr, 0x40), str)
                return(ptr, 0x60)
            }
            if eq(mod(num, 5), 0) {
                let str := "buzz"
                let len := 4
                let ptr := mload(0x40)
                mstore(ptr, 0x20)
                mstore(add(ptr, 0x20), len)
                mstore(add(ptr, 0x40), str)
                return(ptr, 0x60)       
            }
            // return empty string
            let ptr := mload(0x40)
            // Default Case: Empty String
            mstore(add(ptr, 0x20), 0) // Length 0
            // Return 0x60 to include the empty data slot for full ABI compliance
            return(ptr, 0x60)
        }
    }
}
