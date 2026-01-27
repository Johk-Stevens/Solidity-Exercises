// SPDX-License-Identifier: AGPL-3.0-or-later
pragma solidity ^0.8.13;

contract AnonymonusEventWithComplexData {
    enum Gender {
        Male,
        Female,
        Trans
    }

    struct Person {
        string name;
        uint256 age;
        Gender gender;
    }

    // EMIT ME!!!
    event MyEvent(address indexed emitter, bytes32 indexed id, Person person);

    function main(address emitter, bytes32 id, Person memory person) external {
        assembly {
    // 1. Extract data from the 'person' memory struct
    let nameOffset := mload(person)
    let age := mload(add(person, 0x20))
    let gender := mload(add(person, 0x40))

    // 2. Resolve the actual pointer to the string and its length
    let namePtr := add(person, nameOffset)
    let nameLength := mload(namePtr)
    
    // 3. Calculate padded size: (len + 31) & ~31
    let namePaddedSize := and(add(nameLength, 0x1f), not(0x1f))
    
    // 4. Get free memory and build the ABI structure
    let dataPtr := mload(0x40)
    
    mstore(dataPtr, 0x20)                // Wrapper offset to struct
    mstore(add(dataPtr, 0x20), 0x60)     // Struct Field 1: Offset to string (3 words in)
    mstore(add(dataPtr, 0x40), age)      // Struct Field 2: age
    mstore(add(dataPtr, 0x60), gender)   // Struct Field 3: gender
    mstore(add(dataPtr, 0x80), nameLength) // String Length
    
    // 5. Copy the actual string content
    let src := add(namePtr, 0x20)        // Skip length word of source string
    let dest := add(dataPtr, 0xa0)       // Destination after length word
    for { let i := 0 } lt(i, namePaddedSize) { i := add(i, 0x20) } {
        mstore(add(dest, i), mload(add(src, i)))
    }
    
    // 6. Total size = 0x20 (wrap) + 0x60 (struct head) + 0x20 (str len) + padded data
    let totalSize := add(0xa0, namePaddedSize)
    
    log3(
        dataPtr,
        totalSize,
        0,              // Topic 0: 0 for anonymous
        emitter,        // Topic 1
        id              // Topic 2
    )
}


    }
}
