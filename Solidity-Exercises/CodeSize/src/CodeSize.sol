// SPDX-License-Identifier: BUSL-1.1
pragma solidity ^0.8.13;

contract CodeSize {
    /**
     * The challenge is to create a contract whose runtime code (bytecode) size is greater than 1kb but less than 4kb
     */
    mapping(address => uint256) public data;
    string public constant VERSION = "1.0.0-challenge-bloat-active";

    // Adding multiple functions with similar logic increases size
    function complexActionOne(uint256 x) public {
        require(x > 0, "Error: The input value must be strictly greater than zero to proceed");
        data[msg.sender] = x * 2;
    }

    function complexActionTwo(uint256 x) public {
        require(x < 100, "Error: The input value must be strictly less than one hundred to proceed");
        data[msg.sender] = x + 10;
    }

    // A large array of constants or strings also inflates bytecode
    function getLargeMetadata() public pure returns (string memory) {
        return "This is a very long string used to specifically increase the runtime bytecode size of this contract to meet the challenge requirements of being over one kilobyte.";
    }
}
