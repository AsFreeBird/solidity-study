

//结构体
    // struct
    //例  struct Student{ string name; uint age}
    //实例  Student public student = Student("Tom",18);

//映射 Mapping 类似字典,存储键值对

    //mapping(address=>unit) public balances;
    //多级映射 mapping(address=>mapping(string=>uint256))
    // ***特点：映射不能遍历，不支持.length，不支持 delete all
//数组 
    // 定义 unit[] public scores   Student[] public  stuentList;
    //添加元素 scores.push(100) 
    //读取元素 scores[0]
    //删除 delete scores[1]
    // 获取数组长度
// 练习

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract StudentManager{
    struct Student{
        string name;
        uint age;
        address account;
    }

    mapping (uint => Student) public students;
    uint[] public studentIds;
    uint public studentCount;

    function addStudent(string memory name,uint age) public {
        students[studentCount] = Student(name,age,msg.sender);
        studentIds.push(studentCount);
        studentCount++;
    }

    function getStudent(uint id) public view returns (string memory, uint, address){
        Student memory s = students[id];
        return (s.name, s.age, s.account);
    }

    function getAllStudents() public view returns (Student[] memory){
        Student[] memory result = new Student[](studentCount);
        for(uint i = 0;i<studentCount;i++){
            result[i] = students[i];
        }
        return result;
    }



}


