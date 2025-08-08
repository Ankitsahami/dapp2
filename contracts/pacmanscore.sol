// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract PacmanScore {
    struct Score {
        uint256 points;
        uint256 timestamp;
    }

    mapping(address => Score[]) public scores;

    event ScoreSaved(address player, uint256 points, uint256 timestamp);

    function saveScore(uint256 _points) public {
        scores[msg.sender].push(Score(_points, block.timestamp));
        emit ScoreSaved(msg.sender, _points, block.timestamp);
    }

    function getScores(address _player) public view returns (Score[] memory) {
        return scores[_player];
    }
}
