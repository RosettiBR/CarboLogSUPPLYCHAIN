// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol"; 
import "@openzeppelin/contracts/access/Ownable.sol";
import "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol"; 

contract CarboStaking is ReentrancyGuard, Ownable {
    IERC20 public stakingToken;
    AggregatorV3Interface internal priceFeed;

    struct Stake {
        uint256 amount;
        uint256 timestamp;
        bool active;
    }

    mapping(address => Stake) public stakes;
    uint256 public rewardRate = 10; // Taxa base de recompensa

    event Staked(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount, uint256 reward);

    constructor(address _stakingToken, address _priceFeed) Ownable(msg.sender) {
        stakingToken = IERC20(_stakingToken);
        // Endereço do Oráculo
        priceFeed = AggregatorV3Interface(_priceFeed);
    }

    // Buscar preço no Oráculo
    function getLatestPrice() public view returns (int) {
        ( , int price, , , ) = priceFeed.latestRoundData();
        return price;
    }

    function stake(uint256 _amount) external nonReentrant {
        require(_amount > 0, "Quantia deve ser maior que zero");
        
        stakingToken.transferFrom(msg.sender, address(this), _amount);
        
        stakes[msg.sender] = Stake({
            amount: _amount,
            timestamp: block.timestamp,
            active: true
        });

        emit Staked(msg.sender, _amount);
    }

    function withdraw() external nonReentrant {
        Stake storage userStake = stakes[msg.sender];
        require(userStake.active, "Nao ha stake ativo");

        // Lógica de recompensa
        uint256 duration = block.timestamp - userStake.timestamp;
        int currentPrice = getLatestPrice();
        
        // multiplicador para o oráculo (multiplicando por 1 para não dar erro)
        // Se o preço estiver alto, aumentamos o multiplicador
        uint256 priceMultiplier = currentPrice > 0 ? uint256(currentPrice) / 1e8 : 1; 
       
       // quantia (amount) * taxa (rewardRate) * tempo (duration) * preco (currentPrice)
        uint256 reward = (userStake.amount * rewardRate * duration * priceMultiplier) / 1e12; // Dividindo para evitar overflow

        uint256 total = userStake.amount + reward;
        userStake.active = false;
        userStake.amount = 0;

        stakingToken.transfer(msg.sender, total);
        emit Withdrawn(msg.sender, userStake.amount, reward);
    }
}