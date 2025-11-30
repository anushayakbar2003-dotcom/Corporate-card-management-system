OnChainCard - Zootopia Enterprise 
Immediate Testing
Install MetaMask browser extension

Switch to Sepolia Testnet (Chain ID: 11155111)

Get Test ETH from Sepolia Faucet

Connect Wallet and explore both Employee & Admin views

📋 Table of Contents
Project Overview

Remix IDE Development

Smart Contracts

Frontend Integration

Installation & Setup

Usage Guide

Testing & Deployment

Technical Architecture

File Structure

Troubleshooting

🎯 Project Overview
OnChainCard transforms corporate expense management using blockchain technology with a fun Zootopia Police Department theme. This project was developed as a BSFT 5th Semester Blockchain Final Project demonstrating full-stack dApp development.

🎓 Educational Objectives Met
Smart contract design & development

Frontend dApp integration

Token & NFT implementation
Role-based access control

Real blockchain deployment

Comprehensive testing

  Key Innovations
Multi-role System: Officer, Admin, and DAO governance

Themed Experience: Complete Zootopia visual design

Gas Optimization: Efficient contract operations

Real-time Updates: Live transaction tracking

Mobile Responsive: Works on all devices

🛠️ Remix IDE Development Journey
Phase 1: Contract Development in Remix
📝 Contract Creation Process
Accessed Remix IDE at remix.ethereum.org

Created new workspace "OnChainCard-Zootopia"

Developed 5 smart contracts in /contracts folder:

CardManager.sol - Main business logic

CARDToken.sol - ERC-20 token

StatementNFT.sol - ERC-721 NFTs

RelayerRegistry.sol - Transaction relayers

Governance.sol - DAO voting system

🔧 Compilation Challenges & Solutions
Initial Errors Encountered:

solidity
// Error: Undeclared identifier
_setupRole(DEFAULT_ADMIN_ROLE, msg.sender);
// Solution: Changed to
_grantRole(DEFAULT_ADMIN_ROLE, msg.sender);
Compilation Order:

First: CARDToken.sol 

Second: StatementNFT.sol 

Third: RelayerRegistry.sol 

Fourth: CardManager.sol 

Fifth: Governance.sol 

Phase 2: Deployment on Sepolia Testnet
🚀 Deployment Steps in Remix
Connected MetaMask to Remix ("Injected Provider")

Selected Sepolia Testnet in MetaMask

Deployed in Correct Order:

CARDToken → 0x044436936DE1316c54AcCe097d6e2F8FF044dae5

StatementNFT → 0xCa6Bf716088598Df1181658E9dC3D7dB1a23A811

RelayerRegistry → 0x08D66b4AC0C1960e10FD216D2D208C1e999B151B

CardManager → 0xCE9212eb6374097BF9BC29F12D708BfD32F18D62

Governance → 0xb6920F13a99beC23b5aEf19E66295807e04CBeB6

⚙️ Post-Deployment Setup in Remix
After deployment, executed these setup transactions:

Grant MINTER Role to CardManager:

javascript
// In CARDToken contract
grantMinterRole("0xCE9212eb6374097BF9BC29F12D708BfD32F18D62")
Grant MINTER Role for NFTs:

javascript
// In StatementNFT contract  
grantMinterRole("0xCE9212eb6374097BF9BC29F12D708BfD32F18D62")
Add Relayer:

javascript
// In RelayerRegistry contract
addRelayer("YOUR_WALLET_ADDRESS")
Register Company & Issue Test Card:

javascript
// In CardManager contract
registerCompany("YOUR_WALLET_ADDRESS")
issueCard("YOUR_WALLET_ADDRESS", "1000000000000000000", "5000000000000000000")
Phase 3: Frontend Integration
📄 ABI Extraction from Remix
For each contract in Remix:

Go to "Solidity Compiler" tab

Click "ABI" copy button

Paste into scripts/abi.js

🔗 Contract Address Configuration
Updated scripts/config.js with deployed addresses:

javascript
const CONFIG = {
    CARD_MANAGER_ADDRESS: "0xCE9212eb6374097BF9BC29F12D708BfD32F18D62",
    CARD_TOKEN_ADDRESS: "0x044436936DE1316c54AcCe097d6e2F8FF044dae5",
    // ... other addresses
};
📜 Smart Contracts Architecture
Contract Addresses (Sepolia Testnet)
Contract	Address	Etherscan
CardManager	0xCE9212eb6374097BF9BC29F12D708BfD32F18D62	https://sepolia.etherscan.io/address/0xCE9212eb6374097BF9BC29F12D708BfD32F18D62

CARDToken	0x044436936DE1316c54AcCe097d6e2F8FF044dae5	https://sepolia.etherscan.io/address/0x044436936DE1316c54AcCe097d6e2F8FF044dae5

StatementNFT	0xCa6Bf716088598Df1181658E9dC3D7dB1a23A811     https://sepolia.etherscan.io/address/0xCa6Bf716088598Df1181658E9dC3D7dB1a23A811
	
RelayerRegistry	0x08D66b4AC0C1960e10FD216D2D208C1e999B151B	https://sepolia.etherscan.io/address/0x08D66b4AC0C1960e10FD216D2D208C1e999B151B

Governance	0xb6920F13a99beC23b5aEf19E66295807e04CBeB6	https://sepolia.etherscan.io/address/0xb6920F13a99beC23b5aEf19E66295807e04CBeB6
Smart Contract Details
🏢 CardManager.sol - Core Logic
solidity
// Key Features:
- Role-based access control (ADMIN_ROLE, COMPANY_ROLE, EMPLOYEE_ROLE)
- Daily & monthly spending limits
- Transaction authorization with merchant tracking
- Stake management for credit backing
- Emergency card freezing capability

// Main Functions:
function issueCard(address employee, uint256 dailyLimit, uint256 monthlyLimit)
function authorizeTransaction(uint256 cardId, address merchant, uint256 amount, string description)
function stakeTokens() external payable
function freezeCard(uint256 cardId, bool freeze)
💰 CARDToken.sol - ERC-20 Token
solidity
// Token Specifications:
- Name: "Zootopia Card Token"
- Symbol: "ZOO"
- Decimals: 18
- Initial Supply: 1,000,000 ZOO
- Mintable: Yes (controlled by MINTER_ROLE)

// Special Features:
- OpenZeppelin ERC20Permit for gasless approvals
- AccessControl for role management
💡 Note: Used simplified version without snapshots for easier compilation

🎨 StatementNFT.sol - Digital Receipts
solidity
// NFT Specifications:
- Name: "OnChainCard Statement" 
- Symbol: "STAT"
- ERC-721 with URI storage
- IPFS metadata support
- Company-based statement organization
🎨 Frontend Integration
Technologies Used
HTML5: Semantic structure with Zootopia theme

CSS3: Glassmorphism design with animations

JavaScript: Vanilla JS with Ethers.js v5.7.2

Ethers.js: Web3 library for contract interaction

MetaMask: Wallet connection and transaction signing


🔧 Functional Components
Wallet Connection: MetaMask integration with network detection

Role Switching: Seamless between Employee and Admin views

Real-time Updates: Live transaction status tracking

Modal System: Glassmorphism design for actions

Responsive Design: Mobile-first approach

Frontend Contract Integration
Wallet Connection Flow
javascript
async connectWallet() {
    // 1. Check MetaMask availability
    // 2. Request account access
    // 3. Setup Ethers provider & signer
    // 4. Initialize contract instances
    // 5. Load blockchain data
}
Contract Interaction Example
javascript
async handlePayment() {
    // 1. Get user input from modal
    // 2. Convert amount to wei
    // 3. Call CardManager.authorizeTransaction()
    // 4. Wait for transaction confirmation
    // 5. Update UI with new transaction
}
 Installation & Local Development
Option 1: Simple Static Hosting
Download all files to a folder

Serve with local HTTP server:

bash
# Using Python
python -m http.server 8000

# Using Node.js http-server
npx http-server

# Using PHP
php -S localhost:8000
Open http://localhost:8000 in browser

Option 2: Advanced Development Setup
Clone repository (if using Git)

Install live server:

bash
npm install -g live-server
live-server --port=8000
Required Setup
MetaMask Installation

Sepolia Testnet Configuration

Test ETH from faucet

👥 Usage Guide
👮 For ZPD Officers (Employee View)
Getting Started
Connect Wallet using MetaMask

View Your ZPD Card with spending limits

Check Transaction History in real-time

Authorizing Expenses
Click "Authorize Expense" button

Fill in transaction details:

Merchant: "Pawpsicle Stand"

Amount: 50 ZOO

Description: "Emergency snacks"

Confirm in MetaMask

Watch transaction status update

Card Management
Freeze Card: Immediate suspension if lost/stolen

View Statements: Digital NFT-based receipts

Spending Tracking: Real-time limit monitoring

🏢 For Department Admins
Department Setup
Register Company (requires ADMIN_ROLE)

Stake Department Funds for credit backing

Issue Officer Cards with custom limits

Management Functions
Card Issuance: Create new officer cards

Stake Management: Add/remove department funds

Transaction Oversight: Monitor all department spending

Emergency Controls: Freeze any department card

🎯 Testing Scenarios
Scenario 1: Basic Transaction
Employee authorizes 50 ZOO at "Pawpsicle Stand"

Transaction appears in history with "AUTHORIZED" status

Card balance updates in real-time

Scenario 2: Admin Operations
Admin issues new card to officer

Sets 1000 ZOO daily limit

Officer can now make transactions

Scenario 3: Emergency Response
Officer freezes card (simulated theft)

Attempted transactions are blocked

Admin can unfreeze when safe

🧪 Testing & Quality Assurance
Smart Contract Testing in Remix
Unit Tests Performed
✅ Card Issuance: Successful card creation with limits

✅ Transaction Authorization: Proper spending validation

✅ Role-based Access: Correct permission enforcement

✅ Limit Enforcement: Daily/monthly spending caps

✅ Emergency Features: Card freezing functionality

✅ Stake Management: Department fund handling

Integration Tests
✅ Contract Interactions: Cross-contract function calls

✅ Event Emission: Proper blockchain event logging

✅ Error Handling: Comprehensive revert conditions

✅ Gas Optimization: Efficient contract operations

Frontend Testing
User Experience Tests
✅ Wallet Connection: MetaMask integration

✅ Network Switching: Sepolia detection

✅ Transaction Flow: End-to-end payment process

✅ Error Recovery: Graceful failure handling

✅ Mobile Responsiveness: Cross-device compatibility