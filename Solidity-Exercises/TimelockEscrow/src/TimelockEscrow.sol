// SPDX-License-Identifier: BUSL-1.1
pragma solidity ^0.8.13;

contract TimelockEscrow {
    address public seller;
    struct buyerDetails {
        uint256 amount;
        uint256 unlockTime;
    }
    mapping (address => buyerDetails) buyerData;

    /**
     * The goal of this exercise is to create a Time lock escrow.
     * A buyer deposits ether into a contract, and the seller cannot withdraw it until 3 days passes. Before that, the buyer can take it back
     * Assume the owner is the seller
     */

    constructor() {
        seller = msg.sender;
    }

    
    /**
     * creates a buy order between msg.sender and seller
     * escrows msg.value for 3 days which buyer can withdraw at anytime before 3 days but afterwhich only seller can withdraw
     * should revert if an active escrow still exist or last escrow hasn't been withdrawn
     */
    function createBuyOrder() external payable {
        // your code here
        require(buyerData[msg.sender].amount == 0, "Already a current buyer");
        require(msg.value > 0, "No ETH transferred");

        buyerData[msg.sender] = buyerDetails(msg.value, block.timestamp + 3 days);
    }

    /**
     * allows seller to withdraw after 3 days of the escrow with @param buyer has passed
     */
    function sellerWithdraw(address buyer) external {
        // your code here
        require(block.timestamp > buyerData[buyer].unlockTime, "3 days haven't passed");
        require(buyerData[buyer].amount > 0, "No money left to withdraw");
        uint256 amt = buyerData[buyer].amount;
        delete buyerData[buyer];
        (bool success, ) = payable(seller).call{value : amt}("");
        require(success, "Withdrawal unsuccessful");
    }

    /**
     * allows buyer to withdraw at anytime before the end of the escrow (3 days)
     */
    function buyerWithdraw() external {
        // your code here
        require(block.timestamp < buyerData[msg.sender].unlockTime, "3 days have passed");
        require(buyerData[msg.sender].amount > 0, "No ETH deposited");
        uint256 amt = buyerData[msg.sender].amount;
        delete buyerData[msg.sender];
        (bool success, ) = payable(msg.sender).call{value : amt}("");
        require(success, "Withdrawal unsuccessful");
    }

    // returns the escrowed amount of @param buyer
    function buyerDeposit(address buyer) external view returns (uint256) {
        // your code here
        return buyerData[buyer].amount;
    }
}
