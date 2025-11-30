// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

import "@openzeppelin/contracts/access/AccessControl.sol";

contract Governance is AccessControl {
    bytes32 public constant VOTER_ROLE = keccak256("VOTER_ROLE");
    bytes32 public constant ADMIN_ROLE = keccak256("ADMIN_ROLE");

    uint256 public votingPeriod = 3 days;
    uint256 public proposalCount;
    uint256 public quorum;
    
    struct Proposal {
        uint256 id;
        address proposer;
        string description;
        uint256 yes;
        uint256 no;
        uint256 startAt;
        bool executed;
    }
    
    mapping(uint256 => Proposal) public proposals;
    mapping(uint256 => mapping(address => bool)) public voted;

    event ProposalCreated(uint256 indexed id, address proposer, string description);
    event Voted(uint256 indexed id, address voter, bool support);
    event ProposalExecuted(uint256 indexed id);

    constructor(uint256 _quorum) {
        _grantRole(DEFAULT_ADMIN_ROLE, msg.sender);
        _grantRole(ADMIN_ROLE, msg.sender);
        quorum = _quorum;
    }

    function propose(string memory description) external onlyRole(VOTER_ROLE) returns (uint256) {
        uint256 id = proposalCount++;
        proposals[id] = Proposal({
            id: id,
            proposer: msg.sender,
            description: description,
            yes: 0,
            no: 0,
            startAt: block.timestamp,
            executed: false
        });
        
        emit ProposalCreated(id, msg.sender, description);
        return id;
    }

    function vote(uint256 proposalId, bool support) external onlyRole(VOTER_ROLE) {
        Proposal storage p = proposals[proposalId];
        require(block.timestamp <= p.startAt + votingPeriod, "Governance: closed");
        require(!voted[proposalId][msg.sender], "Governance: voted");
        
        voted[proposalId][msg.sender] = true;
        if (support) {
            p.yes += 1;
        } else {
            p.no += 1;
        }
        
        emit Voted(proposalId, msg.sender, support);
    }

    function executeProposal(uint256 proposalId) external onlyRole(ADMIN_ROLE) {
        Proposal storage p = proposals[proposalId];
        require(!p.executed, "Governance: already executed");
        require(p.yes >= quorum, "Governance: quorum not reached");
        
        p.executed = true;
        emit ProposalExecuted(proposalId);
    }

    function addVoter(address voter) external onlyRole(ADMIN_ROLE) {
        _grantRole(VOTER_ROLE, voter);
    }
}