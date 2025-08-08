const hre = require("hardhat");

async function main() {
  const Pacman = await hre.ethers.getContractFactory("Pacman");
  const pacman = await Pacman.deploy();

  await pacman.waitForDeployment(); // This replaces deployed()

  console.log("Pacman deployed to:", await pacman.getAddress());
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });
