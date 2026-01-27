// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract WriteTwoDynamicArraysToStorage {
    uint256[] public writeHere1;
    uint256[] public writeHere2;

    function main(uint256[] calldata x, uint256[] calldata y) external {
        assembly {
            // your code here
            // write the dynamic calldata array `x` to storage variable `writeHere1` and
            // dynamic calldata array `y` to storage variable `writeHere2`
            let lenX := x.length
            let lenY := y.length
            let w1Slot := writeHere1.slot
            let w2Slot := writeHere2.slot
            sstore(w1Slot, lenX)
            sstore(w2Slot, lenY)
            let ptr := mload(0x40)
            mstore(ptr, w1Slot)
            let dataStartW1 := keccak256(ptr, 0x20)
            for {let i := 0} lt(i, lenX) {i := add(i, 1)} {
                let value := calldataload(add(x.offset, mul(i, 32)))
                sstore(add(dataStartW1, i), value)
            }
            mstore(ptr, w2Slot)
            let dataStartW2 := keccak256(ptr, 0x20)
            for {let i := 0} lt(i, lenY) {i := add(i, 1)} {
                let value := calldataload(add(y.offset, mul(i, 32)))
                sstore(add(dataStartW2, i), value)
            }
        }
    }
}
