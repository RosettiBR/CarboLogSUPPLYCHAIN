// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract CarboDeliveryNFT is ERC721URIStorage, Ownable {
    uint256 private _nextTokenId;

    // Struct para armazenar dados importantes on-chain
    struct DeliveryData {
        uint256 co2Saved; // usarei peso em kg
        string routeId;
        uint256 timestamp;
    }

    // Mapping de ID
    mapping(uint256 => DeliveryData) public certificateData;

    event CertificateIssued(uint256 indexed tokenId, address indexed transportadora, string routeId);

    constructor() ERC721("Carbo Delivery Certificate", "CDC") Ownable(msg.sender) {}

    // Função para emitir certificados (mint)
    function issueCertificate(
        address transportadora, 
        string memory tokenURI, 
        uint256 _co2Saved, 
        string memory _routeId
    ) public onlyOwner returns (uint256) {
        uint256 tokenId = _nextTokenId++;
        
        _safeMint(transportadora, tokenId);
        _setTokenURI(tokenId, tokenURI); // Link para o JSON de metadata

        // Dados importantes on-chain para auditoria fácil
        certificateData[tokenId] = DeliveryData({
            co2Saved: _co2Saved,
            routeId: _routeId,
            timestamp: block.timestamp
        });

        emit CertificateIssued(tokenId, transportadora, _routeId);
        return tokenId;
    }
}