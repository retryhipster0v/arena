import { ethers } from "hardhat";
import * as dotenv from "dotenv";

dotenv.config();

async function main() {
  const [deployer] = await ethers.getSigners();

  console.log("Deploying contracts...");
  const balance = await ethers.provider.getBalance(deployer.address);
  console.log("Account balance:", ethers.formatEther(balance), "ETH");

  // Deploy TournamentPlatform
  console.log("\nDeploying TournamentPlatform...");
  const TournamentPlatform = await ethers.getContractFactory("TournamentPlatform");
  const tournamentPlatform = await TournamentPlatform.deploy();
  await tournamentPlatform.waitForDeployment();
  const tournamentPlatformAddress = await tournamentPlatform.getAddress();
  console.log("TournamentPlatform deployed to:", tournamentPlatformAddress);

  // Deploy MatchManager
  console.log("\nDeploying MatchManager...");
  const MatchManager = await ethers.getContractFactory("MatchManager");
  const matchManager = await MatchManager.deploy();
  await matchManager.waitForDeployment();
  const matchManagerAddress = await matchManager.getAddress();
  console.log("MatchManager deployed to:", matchManagerAddress);

  // Deploy ScoreTracker
  console.log("\nDeploying ScoreTracker...");
  const ScoreTracker = await ethers.getContractFactory("ScoreTracker");
  const scoreTracker = await ScoreTracker.deploy();
  await scoreTracker.waitForDeployment();
  const scoreTrackerAddress = await scoreTracker.getAddress();
  console.log("ScoreTracker deployed to:", scoreTrackerAddress);

  // Summary
  console.log("\n" + "=".repeat(60));
  console.log("Deployment Summary");
  console.log("=".repeat(60));
  console.log("TOURNAMENT_PLATFORM:", tournamentPlatformAddress);
  console.log("MATCH_MANAGER:", matchManagerAddress);
  console.log("SCORE_TRACKER:", scoreTrackerAddress);
  console.log("=".repeat(60));

  // Save addresses to .env format
  console.log("\nAdd these to your .env file:");
  console.log(`TOURNAMENT_PLATFORM_ADDRESS=${tournamentPlatformAddress}`);
  console.log(`MATCH_MANAGER_ADDRESS=${matchManagerAddress}`);
  console.log(`SCORE_TRACKER_ADDRESS=${scoreTrackerAddress}`);
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });