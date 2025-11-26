# EncryptedTournament

Tournament platform with confidential results. Rankings computed without revealing individual results.

## Overview

EncryptedTournament enables tournaments where match results remain encrypted while rankings are computed.

## Features

- Encrypted tournament creation
- Private participant registration
- Confidential match results
- Encrypted winner determination
- Private prize pools
- Public decryption of final results

## Setup

```bash
npm install
npm run compile
npm run deploy
```

## Structure

```
EncryptedTournament/
├── tournament/
│   ├── TournamentPlatform.sol
│   ├── BracketManager.sol
│   └── PrizeDistributor.sol
├── deploy/
├── test/
└── ui/
```

## Contracts

- **TournamentPlatform** - Main tournament platform
- **BracketManager** - Encrypted bracket management
- **PrizeDistributor** - Private prize distribution

## Tech

- Zama FHEVM v0.9
- Hardhat
- React

MIT


