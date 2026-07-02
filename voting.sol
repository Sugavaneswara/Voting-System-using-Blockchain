pragma solidity ^0.8.10;

contract Voting{
  struct Candidate{
    uint id;
    string name;
    uint voteCount;
  }
  mapping (uint => Candidate)public candidates;

  mapping (address => bool)public hasVoted;

  uint public candidateCount;

  counstructor(string[] memory _CandidateName){
    candidateCount = 0;
    for(uint i = 0; i < _CandidateName.length; i++){
      addCandidate(_CandidateName[i]);
    }
  }

  function addCandidate(string memory name) private{
    candidateCount++;
    candidates[candidateCount] = Candidate(candidateCount, name, 0);
  }

  function vote(uint _candidateId)public{
    require(_candidateId > 0 && _candidateId <= candidateCount, "Invalid Candidate ID");
    require(!hasVoted[msg.sender], "Already Voted");
    candidates[_candidateId].voteCount++;
    hasVoted[msg.sender] = true;
  }

  function getVoteCount(uint_candidateId)public view returns(uint){
    require(_candidateId > 0 && _candidateId <= candidateCount, "Invalid Candidate ID");
    return candidates[_candidateId].voteCount;
  }
}
