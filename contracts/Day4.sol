// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
//-->修饰符---权限控制
        // 是一段可复用的逻辑代码块。可以包裹一个或多个函数，
        // 在函数执行前、后或中插入一些逻辑
        //用于权限控制、函数执行前检查、减少重复发代码
        // 语法
//     modifier 修饰符名 {
//     // 前置逻辑
//     _; // 执行函数体
//     // 后置逻辑
//          }
    //&写法
    //例
    // modifier onlyoWner(){
    //     require(msg.sender == owner,"你不是合约拥有者");
    //     _;//占位，函数体执行位置
    // }
    //&应用
    // function withdraw() public onlyWoner{

    // }
//合约间调用
    //&合约间调用
    // 1. 通过合约名调用 必须同一文件/同一项目
    // 2. 通过合约地址调用  同一文件或导入
    // 3. 通过合约接口调用 不需要同一文件

    //1.合约名调用
// contract Logic{
//     function greet() public pure returns(string memory){
//         return "Hello";
//     }
// }

// contract Main{
//     Logic logic;
//     constructor(){
//         logic = new Logic();
//     }

//     function callGreet() public view returns(string memory){
//         return logic.greet();
//     }
// }

    //2.通过合约地址调用
// contract Main{
//     Logic public logic;
//     constructor(address _logicAddress){
//         logic= Logic(_logicAddress);//通过地址强制转换成Logic类型
//     }

//     function callGreet()public view returns(string memory){
//         return logic.greet();
//     }
// }
    // 3.合约接口调用
// interface ILogic {
//     function greet() external view returns(string memory);
// }

// contract Main {

//     function callGreet(address _logic) public view returns (string memory) {
//         return ILogic(_logic).greet();
//     }

// }

contract LogicContract{
    uint public counter;
    function increment() public {
        counter++;
    }

    function getCounter() public view returns (uint){
        return counter;
    }
}
contract AdminProxy{
    address public owner;
    LogicContract public logic;
    constructor(address _logic){
        owner = msg.sender;
        logic = LogicContract(_logic);
    }

    modifier onlyOwner(){
        require(msg.sender == owner,"Not owner");
        _;
    }

    function callIncrement() public onlyOwner{
        logic.increment();
    }

    function readCounter() public view returns (uint){
        return logic.getCounter();
    }


}



