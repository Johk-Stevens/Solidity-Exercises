// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract SetBit {

  function main(uint256 x, uint8 i) external pure returns (uint256) {
      assembly {
          // your code here
          // set the i-th bit of x to 1, keeping every other bit the same
          // return the result
          let mask := shl(i, 1)
          let result := or(x, mask)
          mstore(0x00, result)
          return(0x00, 0x20)
     }
  }
}
