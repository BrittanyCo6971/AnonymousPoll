// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import {FHE, euint8, externalEuint8, euint64} from "@fhevm/solidity/lib/FHE.sol";

contract AnonymousPoll {
    struct Poll {
        string question;
        uint8 options;
        bool active;
        euint64 aggregate;
        uint256 totalVotes;
    }

    mapping(uint256 => Poll) public polls;
    uint256 public nextPollId;
    mapping(uint256 => mapping(address => bool)) public hasSubmitted;

    event PollCreated(uint256 indexed pollId, string question, uint8 options);
    event VoteSubmitted(uint256 indexed pollId, address indexed sender, bytes32 voteHandle);
    event AggregateUpdated(uint256 indexed pollId, bytes32 aggregateHandle);

    constructor() {
        nextPollId = 1;
    }

    function createPoll(string calldata question, uint8 options) external returns (uint256) {
        require(options > 0, "options>0");
        uint256 id = nextPollId++;
        Poll storage p = polls[id];
        p.question = question;
        p.options = options;
        p.active = true;
        p.aggregate = FHE.asEuint64(0);
        p.totalVotes = 0;
        emit PollCreated(id, question, options);
        return id;
    }

    function submitVote(uint256 pollId, externalEuint8 voteExt, bytes calldata attestation) external {
        Poll storage p = polls[pollId];
        require(p.active, "poll not active");
        require(!hasSubmitted[pollId][msg.sender], "already submitted");

        euint8 voteHandle = FHE.fromExternal(voteExt, attestation);
        require(FHE.isSenderAllowed(voteHandle), "not allowed");

        euint64 voteAs64 = FHE.asEuint64(voteHandle);
        euint64 newAgg = FHE.add(p.aggregate, voteAs64);

        p.aggregate = newAgg;
        FHE.allow(p.aggregate, address(this));

        hasSubmitted[pollId][msg.sender] = true;
        p.totalVotes += 1;

        emit VoteSubmitted(pollId, msg.sender, FHE.toBytes32(voteHandle));
        emit AggregateUpdated(pollId, FHE.toBytes32(p.aggregate));
    }

    function closePoll(uint256 pollId) external {
        Poll storage p = polls[pollId];
        require(p.active, "already closed");
        p.active = false;
    }

    function getAggregateHandle(uint256 pollId) external view returns (bytes32) {
        return FHE.toBytes32(polls[pollId].aggregate);
    }
}
