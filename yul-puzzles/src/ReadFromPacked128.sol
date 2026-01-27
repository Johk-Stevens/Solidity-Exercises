// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract ReadFromPacked128 {
    uint128 someValue;
    uint128 readMe;

    function setValue(uint128 v1, uint128 v2) external {
        someValue = v1;
        readMe = v2;
    }

    function main() external view returns (uint256) {
        assembly {
            // your code here
            // unpack and read data from the storage variable `readMe` of type uint128
            // then return it
            let slot := readMe.slot
            let fullWord := sload(slot)
            let value := shr(128, fullWord)
            mstore(0x00, value)
            return(0x00, 32)
        }
    }
}
