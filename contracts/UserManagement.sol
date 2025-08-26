// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/access/Ownable.sol";

contract UserManagement is Ownable {

    enum Role { Doctor, Nurse, Admin, Patient }
    enum PatientStatus { Admitted, Discharged, UnderTreatment, Critical }

    struct Staff {
        address wallet;
        string name;
        Role role;
        bool isActive;
    }

    struct Patient {
        address wallet;
        string name;
        PatientStatus status;
        uint256 admissionDate;
        uint256 dischargeDate;
    }

    Staff[] private _staffList;
    Patient[] private _patientList;
    
    mapping(address => bool) private _isStaff;
    mapping(address => bool) private _isPatient;

    event StaffRegistered(address indexed staff, string name, Role role);
    event PatientRegistered(address indexed patient, string name, PatientStatus status);
    event StatusUpdated(address indexed patient, PatientStatus newStatus);
    
    constructor(address initialOwner) Ownable(initialOwner) {}

    modifier onlyAdmin() {
        require(_isStaff[msg.sender] && _staffList[_getStaffIndex(msg.sender)].role == Role.Admin, "Only admin");
        _;
    }

    modifier onlyStaff() {
        require(_isStaff[msg.sender], "Only staff");
        _;
    }

    function _getStaffIndex(address staff) private view returns (uint256) {
        for (uint256 i = 0; i < _staffList.length; i++) {
            if (_staffList[i].wallet == staff) {
                return i;
            }
        }
        revert("Staff not found");
    }

    function _getPatientIndex(address patient) private view returns (uint256) {
        for (uint256 i = 0; i < _patientList.length; i++) {
            if (_patientList[i].wallet == patient) {
                return i;
            }
        }
        revert("Patient not found");
    }

    // Staff Management
    function registerStaff(address staff, string memory name, Role role) public onlyAdmin {
        require(!_isStaff[staff], "Staff already registered");
        _staffList.push(Staff(staff, name, role, true));
        _isStaff[staff] = true;
        emit StaffRegistered(staff, name, role);
    }

    function deactivateStaff(address staff) external onlyAdmin {
        uint256 index = _getStaffIndex(staff);
        _staffList[index].isActive = false;
    }

    // Patient Management
    function registerPatient(address patient, string memory name, PatientStatus status) external onlyStaff {
        require(!_isPatient[patient], "Patient already registered");
        _patientList.push(Patient(patient, name, status, block.timestamp, 0));
        _isPatient[patient] = true;
        emit PatientRegistered(patient, name, status);
    }

    function updatePatientStatus(address patient, PatientStatus newStatus) external onlyStaff {
        uint256 index = _getPatientIndex(patient);
        _patientList[index].status = newStatus;
        emit StatusUpdated(patient, newStatus);
    }

    // Getters
    function getStaff(uint256 index) external view returns (Staff memory) {
        return _staffList[index];
    }

    function getPatient(uint256 index) external view returns (Patient memory) {
        return _patientList[index];
    }

    function isStaff(address staff) public view returns (bool) {
        return _isStaff[staff];
    }

    function isPatient(address patient) public view returns (bool) {
        return _isPatient[patient];
    }
}