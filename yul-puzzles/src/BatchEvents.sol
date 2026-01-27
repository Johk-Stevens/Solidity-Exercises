// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract BatchEvents {
    // EMIT ME!!!
    event MyEvent(address indexed emitter, bytes32 indexed id, uint256 num);

    function main(address[] memory emitters, bytes32[] memory ids, uint256[] memory nums) external {
        bytes32 eventSignature = keccak256("MyEvent(address,bytes32,uint256)");
        assembly {
            // your code here
            // emit the `MyEvent(address,bytes32,uint256)` event
            // Assuming all arrays (emitters, ids, and nums) are of equal length.
            // iterate over the set of parameters and emit events based on the array length.
            let length := mload(emitters)

            for {let i := 0} lt (i, length ) {i := add(i, 1)} {
                let offset := add(0x20, mul(i, 0x20))
                
                // Load values from arrays
                let emitter := mload(add(emitters, offset))
                let id := mload(add(ids, offset))
                let num := mload(add(nums, offset))
                let freePtr := mload(0x40)
                mstore(freePtr, num)
                log3(freePtr, add(freePtr, 0x20), eventSignature, emitter, id)
            }
        }
    }
}
