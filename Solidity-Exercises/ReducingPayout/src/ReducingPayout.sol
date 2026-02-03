// SPDX-License-Identifier: BUSL-1.1
pragma solidity ^0.8.13;

contract ReducingPayout {
    /*
        This exercise assumes you know how block.timestamp works.
        1. This contract has 1 ether in it, each second that goes by, 
           the amount that can be withdrawn by the caller goes from 100% to 0% as 24 hours passes.
        2. Implement your logic in `withdraw` function.
        Hint: 1 second deducts 0.0011574% from the current %.
    */

    // The time 1 ether was sent to this contract
    uint256 public immutable depositedTime;
    uint256 public constant VALUE = 11574; // 1 second value = 0.0000011574
    constructor() payable {
        depositedTime = block.timestamp;
    }

    function withdraw() public {
        // your code here
        uint256 timeElapsed = block.timestamp - depositedTime;
        uint256 amountToWithdraw = 0 ether;
        if(timeElapsed >= 24 hours) {
            // already set to zero
        }
        else {
        uint256 amountGone = (1 ether * timeElapsed * VALUE)/1000000000;
        amountToWithdraw = 1 ether - amountGone;
        }
        (bool success, ) = msg.sender.call{value: amountToWithdraw}("");
        require(success, "Transfer failed");
    }
}
