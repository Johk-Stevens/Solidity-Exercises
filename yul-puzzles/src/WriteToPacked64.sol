// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract WriteToPacked64 {
    uint64 public someValue1 = 7; // 0-63
    uint64 public writeHere = 1; //64-127
    uint64 public someValue2 = 7; //128-191
    uint64 public someValue3 = 7; //192-255

    function main(uint256 v) external {
        assembly {
            // your code here
            // change the value of `writeHere` storage variable to `v`
            // be careful not to alter the value of `someValue` variable
            let slot := writeHere.slot
            let current := sload(slot)
            let mask := shl(64, shr(192, shl(192, sub(0,1))))
            let newValue := and(current, not(mask))
            v := shl(64, v)
            newValue := or(newValue, v)
            sstore(slot, newValue)
        }
    }
}
