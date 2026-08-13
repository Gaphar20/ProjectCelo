// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract StudentRegistration {

    struct Student {
        string studentId;
        string name;
        string department;
        uint256 level;
        bool registered;
    }

    mapping(string => Student) private students;

    uint256 private studentCount;

    function registerStudent(
        string memory _studentId,
        string memory _name,
        string memory _department,
        uint256 _level
    ) public {
        require(!students[_studentId].registered, "Student already registered");

        students[_studentId] = Student({
            studentId: _studentId,
            name: _name,
            department: _department,
            level: _level,
            registered: true
        });

        studentCount++;
    }

    function getStudent(
        string memory _studentId
    )
        public
        view
        returns (
            string memory,
            string memory,
            string memory,
            uint256,
            bool
        )
    {
        require(students[_studentId].registered, "Student not found");

        Student memory student = students[_studentId];

        return (
            student.studentId,
            student.name,
            student.department,
            student.level,
            student.registered
        );
    }

    function studentExists(
        string memory _studentId
    ) public view returns (bool) {
        return students[_studentId].registered;
    }

    function getStudentCount() public view returns (uint256) {
        return studentCount;
    }
}