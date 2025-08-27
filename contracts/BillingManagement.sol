// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/access/Ownable.sol";
import "./UserManagement.sol";

contract BillingManagement is Ownable {
    struct Bill {
        address patient;
        uint256 amount;
        bool isPaid;
        string description;
    }

    UserManagement public userManager;
    Bill[] private _billList;

    event BillCreated(address indexed patient, uint256 amount, string description);
    event PaymentReceived(address indexed patient, uint256 amount);

    constructor(address initialOwner, address _userManager) Ownable(initialOwner) {
        userManager = UserManagement(_userManager);
    }

    modifier onlyStaff() {
        require(userManager.isStaff(msg.sender), "Only staff");
        _;
    }

    function createBill(address patient, uint256 amount, string memory description) external onlyStaff {
        require(userManager.isPatient(patient), "Patient not registered");
        _billList.push(Bill(patient, amount, false, description));
        emit BillCreated(patient, amount, description);
    }

    function recordPayment(uint256 billId) external payable {
        require(billId < _billList.length, "Invalid bill ID");
        require(!_billList[billId].isPaid, "Bill already paid");
        require(msg.value >= _billList[billId].amount, "Insufficient payment");
        _billList[billId].isPaid = true;
        emit PaymentReceived(_billList[billId].patient, _billList[billId].amount);
    }

    function getBill(uint256 index) external view returns (Bill memory) {
        return _billList[index];
    }
}
