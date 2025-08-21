
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract HelloWorld{

    string public message;
    constructor(string memory _message){
        message = _message;
    }

    function setMessage(string memory _newMessage) public {
        message = _newMessage;
    }
    
    //补充 返回值方式

    function getMessage() public view returns(string memory result){
        result = message;
    }

    function getName() public pure returns(string memory){
        return "hello"; // ✅ 这是允许的！
    }

    function getRealName() public pure returns(string memory){
        (string memory realName) = getName(); //元组和多值返回

        return realName;
    }
    
}