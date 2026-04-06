// SPDX-License-Identifier: MIT
pragma solidity ^0.8.7;

contract CrowdFunding {
    address public owner;
    uint256 public minimumContribution;
    uint256 public deadline;
    uint256 public target;
    uint256 public raisedAmount;
    uint256 public totalContributors;

    mapping(address => uint256) public contributors;

    constructor(uint256 _target, uint256 _deadlineInSeconds) {
        owner = msg.sender;
        target = _target;
        // Set deadline safely (add to current timestamp)
        deadline = block.timestamp + _deadlineInSeconds;
        minimumContribution = 1000000000000000; // 0.001 ETH minimum
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this");
        _;
    }

    // 💰 Function to contribute ETH
    function sendEth() public payable {
        require(block.timestamp < deadline, "Crowdfunding period is over");
        require(msg.value >= minimumContribution, "Contribution too low");

        if (contributors[msg.sender] == 0) {
            totalContributors++;
        }

        contributors[msg.sender] += msg.value;
        raisedAmount += msg.value;
    }

    // 🧾 Get total contract balance
    function getContractBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // 💸 Refund contributors if target not met after deadline
    function refund() public {
        require(block.timestamp > deadline, "Deadline not reached yet");
        require(raisedAmount < target, "Target met, cannot refund");
        require(contributors[msg.sender] > 0, "You didn't contribute");

        uint256 value = contributors[msg.sender];
        contributors[msg.sender] = 0;
        payable(msg.sender).transfer(value);
    }

    // 🏦 Owner can withdraw any time for demo purposes
    function withdraw() public onlyOwner {
        require(address(this).balance > 0, "No funds to withdraw");
        payable(owner).transfer(address(this).balance);
    }
}
