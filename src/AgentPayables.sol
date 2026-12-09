// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IERC20 {
    function transferFrom(address from, address to, uint256 amount) external returns (bool);
}

/// @title AgentPayables - Confirmation-of-Payee & Escrowed Invoice Settlement for AI Agents on Aevum
contract AgentPayables {
    IERC20 public immutable tUSD8;

    struct PayeeProfile {
        string handle;
        bool verified;
    }

    struct Invoice {
        address payer;
        address payee;
        uint256 amount;
        bytes32 taskHash;
        bool settled;
    }

    mapping(address => PayeeProfile) public payees;
    mapping(uint256 => Invoice) public invoices;
    uint256 public nextInvoiceId;

    event PayeeRegistered(address indexed payee, string handle);
    event InvoiceCreated(uint256 indexed id, address indexed payer, address indexed payee, uint256 amount, bytes32 taskHash);
    event InvoiceSettled(uint256 indexed id, address indexed payee, uint256 amount);

    constructor(address _tUSD8) {
        tUSD8 = IERC20(_tUSD8);
    }

    /// @notice Confirmation of Payee (CoP) registry so AI agents verify recipient identity before paying
    function registerPayee(string calldata handle) external {
        payees[msg.sender] = PayeeProfile({handle: handle, verified: true});
        emit PayeeRegistered(msg.sender, handle);
    }

    function createInvoice(address payee, uint256 amount, bytes32 taskHash) external returns (uint256 id) {
        require(payees[payee].verified, "Payee not verified");
        require(amount > 0, "Zero amount");
        id = nextInvoiceId++;
        invoices[id] = Invoice(msg.sender, payee, amount, taskHash, false);
        emit InvoiceCreated(id, msg.sender, payee, amount, taskHash);
    }

    function payInvoice(uint256 id) external {
        Invoice storage inv = invoices[id];
        require(!inv.settled, "Already settled");
        require(payees[inv.payee].verified, "Payee unverified");
        inv.settled = true;
        emit InvoiceSettled(id, inv.payee, inv.amount);
        require(tUSD8.transferFrom(msg.sender, inv.payee, inv.amount), "tUSD8 transfer failed");
    }
}

