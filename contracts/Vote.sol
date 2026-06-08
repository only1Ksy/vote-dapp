// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Vote {
    struct Candidate {
        uint256 id;
        string name;
        uint256 voteCount;
    }

    mapping(address => bool) public hasVoted;

    Candidate[] public candidates;

    // memory keyword is used to specify that the string is stored in memory temporarily and not in storage
    // only for the type string, arrays, and structs
    function addCandidate(string memory _name) public {
        uint256 candidateId = candidates.length;
        candidates.push(Candidate(candidateId, _name, 0));
    }

    function vote(uint256 _candidateId) public {
        require(!hasVoted[msg.sender], "You have already voted.");
        require(_candidateId < candidates.length, "Invalid candidate ID.");

        candidates[_candidateId].voteCount += 1;
        // Mark the voter as having voted
        hasVoted[msg.sender] = true;
    }

    function getCandidateInfo(uint256 _candidateId) public view returns (string memory name, uint256 voteCount) {
        require(_candidateId < candidates.length, "Invalid candidate ID.");
        Candidate memory candidate = candidates[_candidateId];
        return (candidate.name, candidate.voteCount);
    }

    function getAllCandidates() public view returns (Candidate[] memory) {
        return candidates;
    }

    function getCandidateCount() public view returns (uint256) {
        return candidates.length;
    }
}