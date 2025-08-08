// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract Pacman {
    string public gameName = "HemiPac";
    mapping(address => uint256) public highScores;

    function setHighScore(uint256 score) public {
        require(score > highScores[msg.sender], "Score not higher than current high score");
        highScores[msg.sender] = score;
    }

    function getHighScore(address player) public view returns (uint256) {
        return highScores[player];
    }
}
