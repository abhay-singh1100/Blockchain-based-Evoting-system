// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Election {
    string public candidate;

    // Structure of a candidate standing in the election
    struct Candidate {
        uint256 id;
        string name;
        uint256 voteCount;
    }

    // Storing candidates in a mapping
    mapping(uint256 => Candidate) public candidates;

    // Storing addresses of those voters who already voted
    mapping(address => bool) public voters;

    // Number of candidates standing in the election
    uint256 public candidatesCount;

    // Adding 2 candidates during the deployment of the contract
    constructor() {
        addCandidate("raj");
        addCandidate("abhay");
    }

    // Private function to add a candidate
    function addCandidate(string memory _name) private {
        candidatesCount++;
        candidates[candidatesCount] = Candidate(candidatesCount, _name, 0);
    }

    // Public vote function for voting a candidate
    function vote(uint256 _candidate) public {
        require(!voters[msg.sender], "Voter has already voted!");
        require(_candidate <= candidatesCount && _candidate >= 1, "Invalid candidate to vote!");
        voters[msg.sender] = true;
        candidates[_candidate].voteCount++;
    }
}
