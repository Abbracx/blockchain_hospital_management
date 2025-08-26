// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./UserManagement.sol";

contract InventoryManagement is UserManagement {
    struct InventoryItem {
        string name;
        uint256 quantity;
        uint256 price;
    }

    InventoryItem[] private _inventoryList;

    event InventoryUpdated(string itemName, uint256 newQuantity);
    
    constructor(address initialOwner) UserManagement(initialOwner) {}

    function addInventoryItem(string memory name, uint256 quantity, uint256 price) external onlyAdmin {
        _inventoryList.push(InventoryItem(name, quantity, price));
    }

    function updateInventoryQuantity(string memory name, uint256 newQuantity) external onlyAdmin {
        for (uint256 i = 0; i < _inventoryList.length; i++) {
            if (keccak256(bytes(_inventoryList[i].name)) == keccak256(bytes(name))) {
                _inventoryList[i].quantity = newQuantity;
                emit InventoryUpdated(name, newQuantity);
                return;
            }
        }
        revert("Item not found");
    }

    function getInventoryItem(uint256 index) external view returns (InventoryItem memory) {
        return _inventoryList[index];
    }
}