// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./UserManagement.sol";
import "./AppointmentManagement.sol";
import "./BillingManagement.sol";
import "./InventoryManagement.sol";

contract HospitalManagement is UserManagement {
    constructor(address initialOwner) 
    UserManagement(initialOwner)
    {
        // Register the deployer as admin
        registerStaff(msg.sender, "Admin", UserManagement.Role.Admin);
    }

}