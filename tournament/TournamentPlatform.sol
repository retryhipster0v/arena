// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ZamaEthereumConfig} from "@fhevm/solidity/config/ZamaConfig.sol";
import {FHE} from "@fhevm/solidity/lib/FHE.sol";
import {euint32} from "@fhevm/solidity/lib/FHE.sol";

contract TournamentPlatform is ZamaEthereumConfig {
    using FHE for euint32;
    struct Tournament {
        address organizer;
        string name;
        uint256 startTime;
        uint256 endTime;
        bool active;
    }

    struct Match {
        address player1;
        address player2;
        euint32 score1;
        euint32 score2;
        address winner;
        bool completed;
    }

    mapping(uint256 => Tournament) public tournaments;
    mapping(uint256 => Match[]) public matches;
    mapping(uint256 => address[]) public participants;
    uint256 public tournamentCounter;

    event TournamentCreated(uint256 indexed tournamentId, address indexed organizer);
    event ParticipantRegistered(uint256 indexed tournamentId, address indexed participant);
    event MatchCompleted(uint256 indexed tournamentId, uint256 indexed matchId);
    event TournamentEnded(uint256 indexed tournamentId, address indexed winner);

    function createTournament(
        string memory name,
        uint256 duration
    ) external returns (uint256 tournamentId) {
        tournamentId = tournamentCounter++;
        tournaments[tournamentId] = Tournament({
            organizer: msg.sender,
            name: name,
            startTime: block.timestamp,
            endTime: block.timestamp + duration,
            active: true
        });
        emit TournamentCreated(tournamentId, msg.sender);
    }

    function register(uint256 tournamentId) external {
        Tournament storage tournament = tournaments[tournamentId];
        require(tournament.active, "Tournament not active");
        require(block.timestamp < tournament.endTime, "Tournament ended");
        participants[tournamentId].push(msg.sender);
        emit ParticipantRegistered(tournamentId, msg.sender);
    }

    function submitMatchResult(
        uint256 tournamentId,
        uint256 matchId,
        euint32 encryptedScore1,
        euint32 encryptedScore2
    ) external {
        Tournament storage tournament = tournaments[tournamentId];
        require(tournament.active, "Tournament not active");
        
        if (matches[tournamentId].length <= matchId) {
            matches[tournamentId].push();
        }
        
        Match storage currentMatch = matches[tournamentId][matchId];
        currentMatch.score1 = encryptedScore1;
        currentMatch.score2 = encryptedScore2;
        currentMatch.completed = true;
        
        emit MatchCompleted(tournamentId, matchId);
    }
}

