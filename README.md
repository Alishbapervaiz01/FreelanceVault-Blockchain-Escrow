# FreelanceVault — Blockchain-Based Freelancer Escrow System

FreelanceVault is a classroom project prototype exploring milestone-based escrow for freelance work. It contains a Solidity smart contract and a separate browser-based simulated user interface.

## Objectives
- Demonstrate how escrow can hold a client's payment for a freelance project.
- Represent work as milestones.
- Model submission, approval, revision, and payment-release steps.
- Provide a simple interface for demonstrating the workflow.

## Project structure
```text
FreelanceVault_GitHub_Ready/
├── contracts/
│   └── FreelanceVault.sol
├── frontend/
│   ├── index.html
│   └── README.txt
├── remix.config.json
├── .prettierrc.json
└── README.md
```

## Features
### Solidity contract
The `FreelanceVault.sol` contract includes project and milestone data structures and functions/events for the escrow workflow. It uses Solidity `^0.8.20`.

### Simulated frontend
The `frontend/index.html` file provides a browser demo with sample data and Client/Freelancer roles. It demonstrates creating projects, funding escrow in the simulation, submitting milestones, approving or requesting revisions, and releasing simulated payments.

## Technologies
- Solidity (`^0.8.20`)
- Remix IDE / Remix VM for classroom contract compilation and testing
- HTML, CSS, and JavaScript for the simulated frontend

## Requirements
- A modern web browser (Chrome, Edge, or Firefox) to run the simulated frontend.
- Internet connection and Remix IDE access if you want to compile/test the Solidity contract in Remix.
- No package installation is required for the standalone frontend demo.

## How to run the simulated frontend
1. Open the repository's `frontend` folder.
2. Open `index.html` in Chrome, Edge, or Firefox.
3. Use the Client/Freelancer controls to explore the sample workflow.

## How to compile/test the Solidity contract
1. Open Remix IDE: https://remix.ethereum.org/
2. Create or open a Solidity workspace.
3. Upload `contracts/FreelanceVault.sol` into the workspace.
4. In the Solidity Compiler, select a compiler compatible with Solidity `0.8.20` or later within the `0.8.x` series.
5. Compile the contract.
6. For a classroom simulation, select Remix VM under Deploy & Run Transactions and deploy the compiled contract.

## Important implementation note
The frontend is a **standalone simulation**. It uses sample/in-memory data and does not connect to or call the Solidity contract, MetaMask, or a live blockchain. Its simulated actions do not transfer real cryptocurrency. The Solidity contract should be compiled and tested separately in Remix VM unless a blockchain integration is added later.

## Screenshots
Add screenshots of the working project in a `screenshots/` folder and link them here before final submission.

## Repository
Add the final GitHub repository URL here after uploading the project.
