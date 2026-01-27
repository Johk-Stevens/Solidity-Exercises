// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract WriteDynamicArrayToStorage {
    uint256[] public writeHere;

    function main(uint256[] calldata x) external {
        assembly {
            // your code here
            // write the dynamic calldata array `x` to storage variable `writeHere`
            let arrayLocation := writeHere.slot
            let len := x.length
            sstore(arrayLocation, len)
            let ptr := mload(0x40)
            mstore(ptr, arrayLocation)
            let arrayStart := keccak256(ptr, 32)
            for {let i := 0} lt(i, len) {i := add(i, 1)} {
                let element := calldataload(add(x.offset, mul(i, 32)))
                sstore(add(arrayStart, i), element)
            }
        }
    }
}
