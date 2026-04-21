// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract CarboLogToken is ERC20, Ownable {
    
    // Evento para transparência em auditorias
    event TokensMinted(address indexed to, uint256 amount);

    constructor(uint256 initialSupply) ERC20("CarboLog", "CLOG") Ownable(msg.sender) {
        // Criando suprimento inicial para o deployer gerenciar o ecossistema (no caso, Carbo Delivery)
        _mint(msg.sender, initialSupply * 10 ** decimals());
    }

    // Função para emitir novos tokens
    function mintReward(address to, uint256 amount) external onlyOwner {
        _mint(to, amount);
        emit TokensMinted(to, amount);
    }
}