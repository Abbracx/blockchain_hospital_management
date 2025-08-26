// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./UserManagement.sol";

contract AppointmentManagement is UserManagement {
    enum AppointmentStatus { Scheduled, Completed, Cancelled }

    struct Appointment {
        address patient;
        address staff;
        uint256 date;
        AppointmentStatus status;
    }

    Appointment[] private _appointmentList;

    event AppointmentScheduled(address indexed patient, address indexed staff, uint256 date);
    event AppointmentUpdated(uint256 indexed appointmentId, AppointmentStatus status);

    constructor(address initialOwner) UserManagement(initialOwner) {}
    
    function scheduleAppointment(address patient, address staff, uint256 date) external onlyStaff {
        require(isPatient(patient), "Patient not registered");
        require(isStaff(staff), "Staff not registered");
        _appointmentList.push(Appointment(patient, staff, date, AppointmentStatus.Scheduled));
        emit AppointmentScheduled(patient, staff, date);
    }

    function updateAppointmentStatus(uint256 appointmentId, AppointmentStatus status) external onlyStaff {
        require(appointmentId < _appointmentList.length, "Invalid appointment ID");
        _appointmentList[appointmentId].status = status;
        emit AppointmentUpdated(appointmentId, status);
    }

    function getAppointment(uint256 index) external view returns (Appointment memory) {
        return _appointmentList[index];
    }
}