// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/access/Ownable.sol";
import "./UserManagement.sol";
import "./AppointmentManagement.sol";
import "./BillingManagement.sol";
import "./InventoryManagement.sol";

contract HospitalManagement is Ownable {
    UserManagement public userManager;
    AppointmentManagement public appointmentManager;
    BillingManagement public billingManager;
    InventoryManagement public inventoryManager;

    constructor(address initialOwner) Ownable(initialOwner) {
        userManager = new UserManagement(initialOwner);
        appointmentManager = new AppointmentManagement(initialOwner, address(userManager));
        billingManager = new BillingManagement(initialOwner, address(userManager));
        inventoryManager = new InventoryManagement(initialOwner);
        
        userManager.registerStaff(msg.sender, "Admin", UserManagement.Role.Admin);
    }

    // User Management API
    function registerStaff(address staff, string memory name, UserManagement.Role role) external {
        userManager.registerStaff(staff, name, role);
    }

    function registerPatient(address patient, string memory name, UserManagement.PatientStatus status) external {
        userManager.registerPatient(patient, name, status);
    }

    // Appointment Management API
    function scheduleAppointment(address patient, address staff, uint256 date) external {
        appointmentManager.scheduleAppointment(patient, staff, date);
    }

    // Billing Management API
    function createBill(address patient, uint256 amount, string memory description) external {
        billingManager.createBill(patient, amount, description);
    }

    // Inventory Management API
    function addInventoryItem(string memory name, uint256 quantity, uint256 price) external onlyOwner {
        inventoryManager.addInventoryItem(name, quantity, price);
    }
}
