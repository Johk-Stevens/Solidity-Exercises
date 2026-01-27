// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract CreateSimpleCalldata {
    function main(bytes calldata deploymentBytecode) external returns (address) {
        assembly {
            // your code here
            // create a contract using the deploymentBytecode
            // return the address of the contract
            // hint: use the `create` opcode
            // hint: use calldatacopy to copy the deploymentBytecode to memory
            let size := deploymentBytecode.length
            let ptr := mload(0x40)
            calldatacopy(ptr, deploymentBytecode.offset, size)
            let addr := create(0, ptr, size)
            mstore(0x00, addr)
            if iszero(addr) {
                revert(0,0)
            }
            return(0x00, 32)
       }
    }
}