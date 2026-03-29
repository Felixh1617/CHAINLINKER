const hre = require("hardhat");

async function main() {
  const ChainLinker = await hre.ethers.getContractFactory("ChainLinker");
  const contract = await ChainLinker.deploy();

  await contract.waitForDeployment();

  console.log("ChainLinker deployed to:", await contract.getAddress());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});