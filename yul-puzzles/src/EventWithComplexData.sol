// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract EventWithComplexData {
    // EMIT ME!!!
    event MyEvent(address indexed emitter, address[] players, uint256[] scores);

    function main(address emitter, address[] memory players, uint256[] memory scores) external {
        bytes32 eventSignature = keccak256("MyEvent(address,address[],uint256[])");
        assembly {
            // your code here
            // emit the `MyEvent(address,address[],uint256[])` event
            // Hint: Use `log2` to emit the event with the hash as the topic0 and `emitter` as topic1, then the data
            let freePtr := mload(0x40)

            let playersLen := mload(players)
            let scoresLen := mload(scores)
            let playersSize := mul(playersLen, 0x20)
            let scoresSize := mul(scoresLen, 0x20)
            let totalSize := add(0x80, add(playersSize, scoresSize)) // 0x40 for two offsets + 0x40 for two lengths
            mstore(freePtr, 0x40) // offset for players
            // store scores offset 
            mstore(add(freePtr, 0x20), add(playersSize, 0x60))
            //players length
            mstore(add(freePtr, 0x40), playersLen)
            // players data - 2 * 0x20 for offsets and  0x20 for players length
            let playersDataPtr := add(freePtr, 0x60)
            for { let i := 0 } lt(i, playersLen) { i := add(i, 1) } {
                mstore(add(playersDataPtr, mul(i, 0x20)), mload(add(add(players, 0x20), mul(i, 0x20))))
            }
            //scores length
            let scoresDataPtr := add(playersDataPtr, playersSize)
            mstore(scoresDataPtr, scoresLen)
            // scores data
            scoresDataPtr := add(scoresDataPtr, 0x20)
            for { let i := 0 } lt(i, scoresLen) { i := add(i, 1) } {
                mstore(add(scoresDataPtr, mul(i, 0x20)), mload(add(add(scores, 0x20), mul(i, 0x20))))
            }
            
            log2(freePtr, totalSize, eventSignature, emitter)

        }
    }
}
