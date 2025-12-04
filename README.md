# Simple Banking Smart Contract  
A basic Ethereum-based banking system built using **Solidity**, **Remix IDE**, and **MetaMask**.  
This project demonstrates deposits, withdrawals, transfers, and account registration on a decentralized platform.

---

## 🚀 Features
This smart contract supports the following operations:

### ✔ Create Account  
Registers a user inside the banking system.

### ✔ Deposit ETH  
Allows users to deposit Ether directly into their account.

### ✔ Withdraw ETH  
Withdraw Ether to the user's wallet.

### ✔ Transfer ETH  
Transfer Ether from one registered user to another registered user.

### ✔ Check Balance  
View the balance stored for the current user.

---

## 📌 Technologies Used
- **Solidity 0.8.x**
- **Remix IDE**
- **MetaMask Wallet**
- **Ethereum Test Network (Sepolia / Remix VM for testing)**

---

## 📁 Contract File  
`Bank.sol` contains the complete smart contract:

### Contract Functions Overview
| Function | Description |
|----------|-------------|
| `register()` | Creates/Registers a new user account |
| `deposit()` | Deposits ETH into your account (must send value in Remix) |
| `withdraw(uint amount)` | Withdraws ETH from your account |
| `transferTo(address to, uint amount)` | Transfers ETH between registered accounts |
| `checkBalance()` | Returns the caller's balance |
| `balances(address)` | Returns balance for any address |
| `registered(address)` | Checks whether an address is registered |

---

## 🔧 How to Deploy the Contract (Using Remix)

1. Open Remix IDE:  
   👉 https://remix.ethereum.org

2. Create a new file named **Bank.sol**  
   Paste the smart contract code into it.

3. Go to **Solidity Compiler**  
   - Compiler version: `0.8.20` (or any 0.8.x version)  
   - Click **Compile Bank.sol**

4. Go to **Deploy & Run Transactions**  
   Select a deployment environment:
   - **Remix VM (Cancun)** → for testing  
   - **Injected Provider (MetaMask)** → for real testnet deployment (Sepolia)

5. Click **Deploy**

6. Interact with the contract using the on-screen buttons:
   - `register()`  
   - `deposit()` (set value in Remix before clicking)  
   - `withdraw()`  
   - `transferTo()`  
   - `checkBalance()`

---

## 🧪 Example Usage Flow

1. **Register account**  
   Click `register()`

2. **Deposit 1 ETH**  
   - Set `VALUE = 1 Ether` in Remix  
   - Click `deposit()`

3. **Check balance**  
   Click `checkBalance()`

4. **Transfer 0.5 ETH to another user**  
   - Copy second account address  
   - Call: `transferTo(address, amount)`  
     (amount must be in wei, e.g., `500000000000000000`)

5. **Withdraw ETH**  
   Call: `withdraw(amount_in_wei)`

---

## 📦 Project Structure

