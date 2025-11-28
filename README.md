Anonymous Poll — FHEVM dApp

A decentralized, fully homomorphic encrypted polling dApp on Ethereum (Sepolia testnet) using Zama’s FHEVM protocol.
All votes are encrypted → aggregated on-chain → only the aggregate is decrypted.

⚡ Features

Create anonymous polls with multiple options

Submit encrypted votes via Zama Relayer SDK

Homomorphic aggregation of votes

Reveal only the aggregate, preserving voter privacy

Web UI with interactive, premium design

🛠 Quick Start
Prerequisites

Node.js ≥ 20

npm / yarn / pnpm

MetaMask or any injected Ethereum wallet

Installation

Clone the repository

git clone <your-repo-url>
cd anonymous-poll

Install dependencies

npm install

Set up environment variables

npx hardhat vars set MNEMONIC
npx hardhat vars set INFURA_API_KEY
npx hardhat vars set ETHERSCAN_API_KEY # optional

Compile contracts

npm run compile

Run tests

npm run test

Deploy to Local Network
npx hardhat node
npx hardhat deploy --network localhost

Deploy to Sepolia Testnet
npx hardhat deploy --network sepolia
npx hardhat verify --network sepolia <CONTRACT_ADDRESS>

📁 Project Structure
anonymous-poll/
├── contracts/ # Smart contract source files
│ └── AnonymousPoll.sol # Main FHE-enabled polling contract
├── deploy/ # Deployment scripts
├── frontend/ # Web UI for polls
│ └── index.html
├── tasks/ # Hardhat custom tasks
├── test/ # Unit tests
├── hardhat.config.ts # Hardhat configuration
└── package.json # Dependencies and scripts

📜 Available Scripts
Script Description
npm run compile Compile all contracts
npm run test Run unit tests
npm run lint Run linter checks
npm run clean Clean build artifacts
npm run start Serve frontend locally (for UI testing)
🔗 Frontend Integration

UI uses TailwindCSS + Relayer SDK (Zama)

Connect wallet via MetaMask

Create polls, submit encrypted votes, close polls, and reveal aggregates

Supports public decrypt and user decrypt (EIP-712) flows

📚 Documentation

FHEVM Docs

Hardhat Plugin Guide

Relayer SDK Guide

🆘 Support

GitHub Issues: Report bugs

Community: Zama Discord

📄 License

BSD-3-Clause-Clear License. See LICENSE
for details.
