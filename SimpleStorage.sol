// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title SimpleStorage
 * @dev Stores an unsigned integer and provides increment/decrement operations.
 *      The public state variable automatically creates a getter function.
 */
contract SimpleStorage {
    uint256 public storedValue;

    /// @notice Increase the stored value by 1.
    function increment() public {
        storedValue += 1;
    }

    /// @notice Decrease the stored value by 1.
    /// @dev Reverts when the value is already zero to prevent underflow.
    function decrement() public {
        require(storedValue > 0, "SimpleStorage: value is already zero");
        storedValue -= 1;
    }
}
