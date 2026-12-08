FREELANCEVAULT — SIMULATED UI PROTOTYPE

HOW TO RUN
1. Extract this ZIP.
2. Open index.html in Chrome, Edge, or Firefox.
3. No installation, MetaMask, server, or internet connection is required.

WHAT THIS DEMO DOES
- Displays a FreelanceVault dashboard with sample projects and escrow balances.
- Lets you switch between Client and Freelancer roles.
- Client can create a project with multiple milestones.
- Freelancer can submit milestone work after escrow is funded.
- Client can approve a submitted milestone or request a revision.
- Client can release an approved milestone payment.
- Updates project status, summary cards, and simulated transaction history.

IMPORTANT LIMITATION
This is a front-end simulation for a classroom demonstration. It uses in-memory sample data and does not call the Solidity contract, Remix VM, MetaMask, or a real blockchain. No real ETH is transferred. Refreshing the page resets the demo to the sample starting state.

The simulated actions mirror the workflow and role checks in the supplied FreelanceVault.sol contract:
createProject, depositPayment, submitMilestone, approveMilestone,
requestRevision, and releasePayment.
