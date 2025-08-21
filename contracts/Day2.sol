
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
//掌握 Solidity 的基础语法，函数定义与可见性
//数据类型 
    //->基本类型（不需要写）
    //整型  int / unit   uint 是unit256的缩写，为整数，不能为小数
    //布尔 bool 
    //地址 address
    //字节数组 bytes1~bytes32
    //->引用类型（需要写存储位置）
    //字符串 string
     //字节数组  bytes   ，bytes动态的， bytes32 固定大小
    //数组 []   uint[] 
    //映射 mapping  mapping(address=>uint) 不能遍历，只能通过key查询  
    //结构体  struct Personal{  string name;    uint age;}
//函数定义
    // function add(uint a, uint b) public pure returns (uint){
    //     return a+b;
    // }
// 函数可见性
    // public 
    // private 只有当前合约 contract 内能调用
    // internal 当前能用，继承该合约的能用
    // external 外部才能调用

//修饰符
    //view  不修改状态，只读取链上数据
    //pure 纯函数，既不读取也不修改链上数据
    //payable 能接受ETH的函数
//参数传递方式 
    // memory  临时变量，只在函数中有效
    //storage 指向区块链中永久数据
    // calldata 只读 最低gas
//逻辑运算符 一样

//控制结构 
    //if/else

    // function grade(uint sorce) public pure returns (string memory) {
    //     if (sorce >=90){
    //         return "A"
    //     }else if(sorce>=80){
    //         return "B"
    //     }else {
    //         return "C"
    //     }
    // }

    //for/while
    // function sum() public pure returns (uint) {
    //     unit result = 0;
    //     for(uint i=0;i<10;i++){
    //         result +=i;
    //     }
    //     return result;
    // }
//异常处理
    //require 预检查，失败时中止 退还剩余gas
    //assert 断言 不退还gas 0.8+退剩余
    //revert 主动触发归滚 ，并返回错误信息 退剩余gas


contract Bank{
    mapping (address=>uint) public  balances;
    address public owner;
    constructor(){
        owner = msg.sender;
    }

    function deposit() public payable{
        require(msg.value>0,"Must send ETH");
        balances[msg.sender] +=msg.value;
        emit Deposit(msg.sender,msg.value); //发送事件
    }

    function withdraw(uint amount) public {
        require(amount<=balances[msg.sender],"Insufficient balance");
        assert(balances[msg.sender]>=0);
        if (amount>10 ether){
            revert("Too much withdraw in one tx");
        }
        balances[msg.sender] -=amount;
        payable (msg.sender).transfer(amount);
    }
}

//事件（event） 用于与以太坊区块链外部进行通信的机制。
//              合约可以通过emit 发出事件，记录重要操作
//               ，供前端、钱包、监听器（web3.js、ethers.js）获取和展示。
//定义事件  indexed 表示可被外部按值过滤
event Deposit(address indexed user,uint amount);