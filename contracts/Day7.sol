
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

//import 导包
// import "./Day6.sol";
//引入远程文件
// import 'https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/contracts/token/ERC20/ERC20.sol';
//引入整个目录
// import "./document/*";
//引入重命名
// import {BankUser as AA } from "./Day6.sol";
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract MyToken is ERC20 , Ownable {
    constructor() ERC20("MyToken", "MTK") Ownable(msg.sender){
        _mint(msg.sender, 1000000 * 10 ** decimals());
    }

    function mint(address to,uint256 amount) public onlyOwner{
        _mint(to, amount);
    }
}