require("@nomicfoundation/hardhat-toolbox");
require("dotenv").config(); // This loads your private keys from a .env file

/** @type import('hardhat/config').HardhatUserConfig */
module.exports = {
  solidity: "0.8.24",
  networks: {
    sepolia: {
      // You get this URL from Alchemy or Infura
      url: process.env.SEPOLIA_RPC_URL,
      // Your MetaMask private key
      accounts: [process.env.PRIVATE_KEY],
    },
  },
};