
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// 接口
// interface IERC20 {
//     function trasfer(address to,uint256 amount) external returns  (bool);
//     function balanceOf(address account) external returns (uint256);
// }

// contract MyContract{
//     function trasferToken(address tokenAddress,address to,uint256 amount) public returns (bool){
//         IERC20 token = IERC20(tokenAddress);
//         return token.trasfer(to,amount);
//     } 
//     function  getTokenBalance(address tokenAddress,address account) public returns (uint256){
//         IERC20 token = IERC20(tokenAddress);
//         return token.balanceOf(account);
//     }
// }   


interface IBank{
    function deposit() external payable;
    function withdraw(uint256 amount) external;
    function getBalance()  external view returns (uint256); 
}

contract Bank is IBank{

    mapping(address => uint256) public balance;

    function deposit() external payable override {
        require(msg.value > 0, "");//存款金额必须大于0
        balance[msg.sender] += msg.value;
    }

    function withdraw(uint256 amount) external override {
        require(balance[msg.sender] >= amount,"");//余额不足
        balance[msg.sender] -=amount;
        payable (msg.sender).transfer(amount);
    }

    function getBalance() external view override returns (uint256) {
        return balance[msg.sender];
    }
}

contract BankUser{
    function depositToBank(address bankAddress) external{
        IBank bank = IBank(bankAddress);
        bank.deposit();
    }

    function withdrawFromBank(address bankAddress,uint256 amount) external {
        IBank bank = IBank(bankAddress);
        bank.withdraw(amount);
    }

    function getBankBalance(address bankAddress) external view returns (uint256){
        IBank bank = IBank(bankAddress);
        return bank.getBalance();
    }
}