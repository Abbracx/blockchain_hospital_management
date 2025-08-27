// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/access/Ownable.sol";

contract InventoryManagement is Ownable {
    struct InventoryItem {
        string name;
        uint256 quantity;
        uint256 price;
    }

    InventoryItem[] private _inventoryList;

    event InventoryUpdated(string itemName, uint256 newQuantity);
    
    constructor(address initialOwner) Ownable(initialOwner) {}

    function addInventoryItem(string memory name, uint256 quantity, uint256 price) external onlyOwner {
        _inventoryList.push(InventoryItem(name, quantity, price));
    }

    function updateInventoryQuantity(string memory name, uint256 newQuantity) external onlyOwner {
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
