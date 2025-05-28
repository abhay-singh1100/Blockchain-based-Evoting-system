require('dotenv').config();
const HDWalletProvider = require("@truffle/hdwallet-provider");

// Account credentials from which your contract will be deployed
const mnemonic = process.env.MNEMONIC;

// API key of your Datahub account for Avalanche Fuji test network
const APIKEY = process.env.APIKEY;

module.exports = {
  networks: {
    fuji: {
      provider: () => new HDWalletProvider({
        mnemonic: {
          phrase: mnemonic
        },
        providerOrUrl: `https://api.avax-test.network/ext/bc/C/rpc`,
        chainId: 43113
      }),
      network_id: 43113,
      gas: 3000000,
      gasPrice: 470000000000
    }
  },
  compilers: {
    solc: {
      version: "0.8.19", // Use the latest compatible Solidity version
      settings: {
        optimizer: {
          enabled: true,
          runs: 200
        }
      }
    }
  }
}
