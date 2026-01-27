// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract Calculator {
    // perform the arithmetic operations assumming they won't overflow or underflow
    // the list of math operations can be found here:
    // https://docs.soliditylang.org/en/latest/yul.html#evm-dialect

    function add(uint256 x, uint256 y) external pure returns (uint256) {
        assembly {
            // your code here
            // add x and y
            let sum := add(x,y)
            mstore(0x00, sum)
            return (0x00, 32)
        }
    }

    function sub(uint256 x, uint256 y) external pure returns (uint256) {
        assembly {
            // your code here
            // subtract y from x
            let difference := sub(x,y)
            mstore(0x00, difference)
            return (0x00, 32)
        }
    }

    function mul(uint256 x, uint256 y) external pure returns (uint256) {
        assembly {
            // your code here
            // multiply x by y
            let product := mul(x, y)
            mstore(0x00, product)
            return(0x00, 32)
        }
    }

    function div(uint256 x, uint256 y) external pure returns (uint256) {
        assembly {
            // your code here
            // div x by y
            let quotient := div(x, y)
            mstore(0x00, quotient)
            return(0x00, 32)
        }
    }
}
