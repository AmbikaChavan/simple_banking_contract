// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/*
    Simple Banking Smart Contract
    Features:
    ✔ Create account
    ✔ Deposit ETH
    ✔ Withdraw ETH
    ✔ Check balance
    ✔ Transfer ETH to another registered user
    ✔ Event logs for all transactions
*/

contract Bank {

    mapping(address => uint256) public balances;
    mapping(address => bool) public registered;

    event AccountCreated(address account);
    event Deposit(address indexed account, uint amount);
    event Withdraw(address indexed account, uint amount);
    event Transfer(address indexed from, address indexed to, uint amount);

    modifier onlyRegistered() {
        require(registered[msg.sender], "You are not registered!");
        _;
    }

    // Create a new bank account (register)
    function createAccount() public {
        require(!registered[msg.sender], "Account already exists!");
        registered[msg.sender] = true;
        balances[msg.sender] = 0;

        emit AccountCreated(msg.sender);
    }

    // Deposit ETH into bank
    function deposit() public payable onlyRegistered {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        balances[msg.sender] += msg.value;

        emit Deposit(msg.sender, msg.value);
    }

    // Withdraw ETH from bank
    function withdraw(uint256 amount) public onlyRegistered {
        require(balances[msg.sender] >= amount, "Insufficient balance!");

        balances[msg.sender] -= amount;
        payable(msg.sender).transfer(amount);

        emit Withdraw(msg.sender, amount);
    }

    // Transfer ETH to another user
    function transferTo(address to, uint amount) public onlyRegistered {
        require(registered[to], "Recipient is not registered!");
        require(balances[msg.sender] >= amount, "Insufficient balance!");

        balances[msg.sender] -= amount;
        balances[to] += amount;

        emit Transfer(msg.sender, to, amount);
    }

    // Check your balance
    function checkBalance() public view returns(uint256) {
        return balances[msg.sender];
    }
}
