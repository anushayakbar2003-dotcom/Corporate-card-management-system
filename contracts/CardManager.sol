// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

import "@openzeppelin/contracts/access/AccessControl.sol";
import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/utils/Counters.sol";

contract CardManager is AccessControl, ReentrancyGuard {
    using Counters for Counters.Counter;
    Counters.Counter private _cardIds;
    Counters.Counter private _txIds;

    bytes32 public constant ADMIN_ROLE = keccak256("ADMIN_ROLE");
    bytes32 public constant COMPANY_ROLE = keccak256("COMPANY_ROLE");
    bytes32 public constant EMPLOYEE_ROLE = keccak256("EMPLOYEE_ROLE");

    struct Card {
        uint256 id;
        address company;
        address employee;
        uint256 dailyLimit;
        uint256 monthlyLimit;
        uint256 dailySpent;
        uint256 monthlySpent;
        uint256 lastReset;
        bool frozen;
    }

    struct Transaction {
        uint256 id;
        uint256 cardId;
        address merchant;
        uint256 amount;
        string description;
        uint256 timestamp;
        bool settled;
        bool disputed;
    }

    struct Stake {
        uint256 amount;
        uint256 stakedAt;
    }

    mapping(uint256 => Card) public cards;
    mapping(uint256 => Transaction) public transactions;
    mapping(address => Stake) public stakes;
    mapping(address => uint256[]) public companyCards;
    mapping(address => uint256[]) public employeeCards;

    event CardIssued(uint256 indexed cardId, address indexed company, address indexed employee);
    event TransactionAuthorized(uint256 indexed txId, uint256 indexed cardId, address merchant, uint256 amount);
    event TransactionSettled(uint256 indexed txId);
    event StakeAdded(address indexed company, uint256 amount);
    event CardFrozen(uint256 indexed cardId, bool frozen);

    constructor() {
        _grantRole(DEFAULT_ADMIN_ROLE, msg.sender);
        _grantRole(ADMIN_ROLE, msg.sender);
    }

    // Register a company (Admin only)
    function registerCompany(address company) external onlyRole(ADMIN_ROLE) {
        _grantRole(COMPANY_ROLE, company);
    }

    // Issue a new card (Company only)
    function issueCard(address employee, uint256 dailyLimit, uint256 monthlyLimit) 
        external 
        onlyRole(COMPANY_ROLE) 
        returns (uint256) 
    {
        _cardIds.increment();
        uint256 newCardId = _cardIds.current();
        
        cards[newCardId] = Card({
            id: newCardId,
            company: msg.sender,
            employee: employee,
            dailyLimit: dailyLimit,
            monthlyLimit: monthlyLimit,
            dailySpent: 0,
            monthlySpent: 0,
            lastReset: block.timestamp,
            frozen: false
        });

        companyCards[msg.sender].push(newCardId);
        employeeCards[employee].push(newCardId);
        
        // Grant employee role if not already granted
        if (!hasRole(EMPLOYEE_ROLE, employee)) {
            _grantRole(EMPLOYEE_ROLE, employee);
        }

        emit CardIssued(newCardId, msg.sender, employee);
        return newCardId;
    }

    // Authorize a transaction (Employee only)
    function authorizeTransaction(uint256 cardId, address merchant, uint256 amount, string memory description) 
        external 
        onlyRole(EMPLOYEE_ROLE)
        nonReentrant 
        returns (uint256) 
    {
        Card storage card = cards[cardId];
        require(card.employee == msg.sender, "Not card owner");
        require(!card.frozen, "Card frozen");
        require(amount > 0, "Zero amount");

        // Reset limits if needed
        if (block.timestamp > card.lastReset + 1 days) {
            card.dailySpent = 0;
            card.lastReset = block.timestamp;
        }

        require(card.dailySpent + amount <= card.dailyLimit, "Daily limit exceeded");
        require(card.monthlySpent + amount <= card.monthlyLimit, "Monthly limit exceeded");

        card.dailySpent += amount;
        card.monthlySpent += amount;

        _txIds.increment();
        uint256 newTxId = _txIds.current();

        transactions[newTxId] = Transaction({
            id: newTxId,
            cardId: cardId,
            merchant: merchant,
            amount: amount,
            description: description,
            timestamp: block.timestamp,
            settled: false,
            disputed: false
        });

        emit TransactionAuthorized(newTxId, cardId, merchant, amount);
        return newTxId;
    }

    // Stake ETH (Company only)
    function stakeTokens() external payable onlyRole(COMPANY_ROLE) nonReentrant {
        require(msg.value > 0, "No ETH sent");
        stakes[msg.sender].amount += msg.value;
        stakes[msg.sender].stakedAt = block.timestamp;
        emit StakeAdded(msg.sender, msg.value);
    }

    // Settle transaction (Admin or Company)
    function settleTransaction(uint256 txId) external nonReentrant {
        require(hasRole(ADMIN_ROLE, msg.sender) || hasRole(COMPANY_ROLE, msg.sender), "Not authorized");
        
        Transaction storage transaction = transactions[txId];
        require(!transaction.settled, "Already settled");
        require(!transaction.disputed, "Transaction disputed");

        transaction.settled = true;
        emit TransactionSettled(txId);
    }

    // Freeze card (Admin or Company)
    function freezeCard(uint256 cardId, bool freeze) external {
        require(hasRole(ADMIN_ROLE, msg.sender) || cards[cardId].company == msg.sender, "Not authorized");
        cards[cardId].frozen = freeze;
        emit CardFrozen(cardId, freeze);
    }

    // Get stake amount
    function getStake(address company) external view returns (uint256) {
        return stakes[company].amount;
    }

    // Get company cards
    function getCompanyCards(address company) external view returns (uint256[] memory) {
        return companyCards[company];
    }

    // Get employee cards
    function getEmployeeCards(address employee) external view returns (uint256[] memory) {
        return employeeCards[employee];
    }

    // Get card details
    function getCard(uint256 cardId) external view returns (Card memory) {
        return cards[cardId];
    }

    // Get transaction details
    function getTransaction(uint256 txId) external view returns (Transaction memory) {
        return transactions[txId];
    }
}