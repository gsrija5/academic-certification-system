// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Certificate {

    address public owner;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can issue certificates");
        _;
    }

    struct Cert {
        address studentWallet;
        string ipfsCID;
        uint256 issueDate;
    }

    // Mapping: Student Wallet => List of Certificates
    mapping(address => Cert[]) private certificates;

    event CertificateIssued(
        address indexed studentWallet,
        string ipfsCID,
        uint256 issueDate
    );

    // Issue certificate (Only Owner)
    function issueCertificate(
        address _studentWallet,
        string memory _ipfsCID
    ) public onlyOwner {

        certificates[_studentWallet].push(
            Cert({
                studentWallet: _studentWallet,
                ipfsCID: _ipfsCID,
                issueDate: block.timestamp
            })
        );

        emit CertificateIssued(
            _studentWallet,
            _ipfsCID,
            block.timestamp
        );
    }

    // Get certificates for a wallet
    function getCertificates(address _studentWallet)
        public
        view
        returns (Cert[] memory)
    {
        return certificates[_studentWallet];
    }
}