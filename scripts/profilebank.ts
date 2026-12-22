import { network } from "hardhat";

const { ethers } = await network.create({
  network: "hardhatOp",
  chainType: "op",
});

console.log("Sending transaction using the OP chain type");

const [sender] = await ethers.getSigners();
const owner = await sender.sendTransaction({
  to: sender.address,
})

await owner.wait();

console.log("Transaction sent successfully");
