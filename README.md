# Ethereum Election Voting DApp

A decentralized voting application (DApp) built on Ethereum. This project enables transparent, tamper-proof elections using smart contracts, a Node.js/Express backend, and a simple web frontend.

## Features

- **Decentralized Voting:** All votes are recorded on the Ethereum blockchain for transparency and immutability.
- **Real-Time Results:** Vote counts update live as users interact with the DApp.
- **MetaMask Integration:** Secure user authentication and transaction signing via MetaMask.
- **Multiple Network Support:** Easily deploy to local (Ganache) or public testnets (e.g., Fuji).
- **Automated Testing:** Includes Truffle test scripts for contract validation.

## Technologies Used

- **Solidity**: Smart contract development
- **Truffle**: Contract compilation, migration, and testing
- **Web3.js**: Blockchain interaction from the frontend
- **Node.js & Express**: Backend server for serving static files and APIs
- **MetaMask**: Ethereum wallet/browser extension

## Project Structure

```
.  
├── contracts/                # Solidity smart contracts
│   ├── Election.sol
│   └── Migrations.sol
├── migrations/               # Truffle migration scripts
│   ├── 1_initial_migration.js
│   └── 2_deploy_contracts.js
├── build/contracts/          # Compiled contract ABIs and metadata
│   ├── Election.json
│   └── Migrations.json
├── src/                      # Frontend and backend source code
│   ├── contract.js           # Truffle Contract abstraction (browserified)
│   ├── index.html            # Main frontend HTML
│   ├── index.js              # Frontend JS (web3, UI logic)
│   ├── server.js             # Express server serving frontend and contract ABI
│   └── Untitled-3.txt
├── test/                     # Truffle test scripts
│   └── Election.test.js
├── package.json              # Project dependencies and scripts
├── truffle-config.js         # Truffle configuration
├── .gitignore
└── README.md
```

## Getting Started

### Prerequisites

- [Node.js](https://nodejs.org/)
- [Truffle](https://trufflesuite.com/truffle/)
- [Ganache](https://trufflesuite.com/ganache/) (for local blockchain)
- [MetaMask](https://metamask.io/) (browser extension for Ethereum wallet)

### Installation

1. **Clone the repository:**
   ```sh
   git clone <your-repo-url>
   cd ethereum-electionVoting-master
   ```

2. **Install dependencies:**
   ```sh
   npm install
   ```

3. **Configure environment variables (optional):**
   If deploying to a testnet, create a `.env` file in the root directory:
   ```
   MNEMONIC=your mnemonic here
   APIKEY=your Datahub API key here
   PORT=3000
   ```

### Compile and Deploy Contracts

1. **Compile contracts:**
   ```sh
   npx truffle compile
   ```

2. **Deploy contracts to local blockchain:**
   - Start Ganache.
   - In a new terminal:
     ```sh
     npx truffle migrate --network development
     ```

   Or deploy to Fuji testnet:
   ```sh
   npx truffle migrate --network fuji
   ```

### Run the Application

1. **Start the Express server:**
   ```sh
   npm start
   ```
   The server will run on [http://localhost:3000](http://localhost:3000).

2. **Open the DApp:**
   - Visit [http://localhost:3000](http://localhost:3000) in your browser.
   - Connect MetaMask to the correct network (local or Fuji testnet).

## Usage

- The DApp displays a list of candidates and allows users to vote.
- Each account can vote only once.
- Votes are recorded on the Ethereum blockchain.
- Results update in real time after voting.

## Testing

Run Truffle tests with:
```sh
npx truffle test
```
See [`test/Election.test.js`](test/Election.test.js) for sample tests.

## Key Files

- **Smart Contract:** [`contracts/Election.sol`](contracts/Election.sol)
- **Frontend:** [`src/index.html`](src/index.html), [`src/index.js`](src/index.js)
- **Backend/API:** [`src/server.js`](src/server.js)
- **Contract ABI:** [`build/contracts/Election.json`](build/contracts/Election.json)

## Contributing

Contributions are welcome! Please open an issue or submit a pull request for improvements or bug fixes.

## License

MIT

---

**Author:** Raj Ranjan