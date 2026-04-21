CarboLog Protocol: Supply Chain Decarbonization via Web3
Protocolo descentralizado desenvolvido para rastreabilidade e incentivo à descarbonização em cadeias de suprimentos. O sistema utiliza ativos digitais (NFTs) para certificar rotas sustentáveis e um ecossistema de staking e governança para recompensar transportadoras parceiras.

LinkedIn: www.linkedin.com/in/matheus-rosetti-lopes-7a8471373

Link do site: coruscating-florentine-637391.netlify.app 

🏗️ Arquitetura do Sistema
O protocolo é composto por quatro contratos inteligentes interdependentes, operando em uma arquitetura de injeção de dependências:

CarboLogToken ($CLOG): Ativo ERC-20 utilizado para recompensas e poder de voto.

CarboDeliveryNFT (CDC): Ativo ERC-721 que atua como Certificado de Descarbonização, armazenando dados de CO2 economizado e identificadores de rota.

CarboStaking: Módulo de incentivo econômico que integra Oracle Chainlink para indexação de preços e cálculo dinâmico de recompensas.

CarboDAO: Módulo de governança para decisões protocolares, onde o peso do voto é derivado do saldo de $CLOG.

🛠️ Stack Tecnológica
Linguagem: Solidity ^0.8.20

Framework de Desenvolvimento: Remix IDE / Hardhat

Bibliotecas: OpenZeppelin (Security, ERC-20, ERC-721, Access Control)

Oráculo: Chainlink Price Feed (ETH/USD)

Rede: Ethereum Sepolia Testnet

🛡️ Segurança e Auditoria
Implementação baseada em padrões de segurança de contratos inteligentes:

Proteção contra Reentrancy: Aplicação do ReentrancyGuard em todas as funções de movimentação de fundos.

Controle de Acesso: Padrão Ownable para funções administrativas.

Análise Estática: Realizada via Solhint e Remix Static Analysis, mitigando vulnerabilidades comuns de lógica e visibilidade.

🚀 Implementação (Deploy)
Contratos implantados e verificados na rede Sepolia:

CarboLogToken: 0x11B53a7AB2FBfc18624fD18781134f13fF21b52F

CarboDeliveryNFT: 00x928018022207cFB4860BDa8c988D12FccDfb20C2

CarboStaking: 0x63FE3530A027C2cDF01F686A5FA4C40D23a87B70

CarboDAO: 0xC5BE3e8265ca7eD3825971967FE5Bfb95309932E

🖥️ Como Executar a Interface
Clonar o repositório.

Abrir o arquivo index.html em qualquer navegador com a extensão MetaMask instalada.

Conectar à rede Sepolia.

Interagir com as funções de issueCertificate (NFT) e getLatestPrice (Oracle).


📦 Entrega de Projeto (Unidade 1 Capítulo 5)
Este repositório cumpre os seguintes requisitos de entrega do projeto:

[x] Modelagem de Contratos Inteligentes

[x] Implementação de Lógica de Negócio (Staking/DAO)

[x] Integração com Oráculos (Chainlink)

[x] Auditoria Estática de Segurança

[x] Deploy em Testnet Pública

[x] Integração Web3 (Ethers.js)
