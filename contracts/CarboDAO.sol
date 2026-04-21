// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/access/Ownable.sol";
import "./CarboLogToken.sol";

contract CarboDAO is Ownable {
    CarboLogToken public governanceToken;

    enum ProposalStatus { Active, Passed, Executed } // usando enum para gastar menos gas

    struct Proposal {
        string description;
        uint256 voteCount;
        ProposalStatus status;
        uint256 newValue; // Valor a ser alterado (reward)
    }

    Proposal[] public proposals;
    mapping(address => mapping(uint256 => bool)) public hasVoted;

    event ProposalCreated(uint256 proposalId, string description);
    event Voted(address voter, uint256 proposalId);
    event ProposalExecuted(uint256 proposalId);

    constructor(address _tokenAddress) Ownable(msg.sender) {
        governanceToken = CarboLogToken(_tokenAddress);
    }

    // Cria uma nova proposta de votação
    function createProposal(string memory _description, uint256 _newValue) external onlyOwner {
        proposals.push(Proposal({
            description: _description,
            voteCount: 0,
            status: ProposalStatus.Active,
            newValue: _newValue
        }));
        emit ProposalCreated(proposals.length - 1, _description);
    }

    // Função de votar (Peso do voto = Saldo de tokens do usuário)
    function vote(uint256 _proposalId) external {
        Proposal storage proposal = proposals[_proposalId];
        require(proposal.status == ProposalStatus.Active, "Votacao encerrada");
        require(!hasVoted[msg.sender][_proposalId], "Ja votou");

        uint256 voterBalance = governanceToken.balanceOf(msg.sender);
        require(voterBalance > 0, "Nao possui tokens para votar");

        proposal.voteCount += voterBalance;
        hasVoted[msg.sender][_proposalId] = true;

        emit Voted(msg.sender, _proposalId);
    }

    // Executar a proposta (caso o quorum seja atingido)
    function executeProposal(uint256 _proposalId) external onlyOwner {
        Proposal storage proposal = proposals[_proposalId];
        // Quorum de 1000 tokens levando em consideração o fator de 10^18
        require(proposal.voteCount > 1000 * 10**18, "Quorum nao atingido"); 
        
        proposal.status = ProposalStatus.Passed;
        
        // Aqui a DAO enviaria o comando para o contrato de Staking
        
        
        proposal.status = ProposalStatus.Executed;
        emit ProposalExecuted(_proposalId);
    }
}