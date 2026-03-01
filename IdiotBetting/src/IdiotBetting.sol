// SPDX-License-Identifier: BUSL-1.1
pragma solidity ^0.8.13;

contract IdiotBettingGame {
    /*
        This exercise assumes you know how block.timestamp works.
        - Whoever deposits the most ether into a contract wins all the ether if no-one 
          else deposits after an hour.
        1. `bet` function allows users to deposit ether into the contract. 
           If the deposit is higher than the previous highest deposit, the endTime is 
           updated by current time + 1 hour, the highest deposit and winner are updated.
        2. `claimPrize` function can only be called by the winner after the betting 
           period has ended. It transfers the entire balance of the contract to the winner.
    */
    uint256 depositedAt = block.timestamp;
    uint256 highestDeposit;
    address highestDepositer;

    function bet() public payable {
        // your code here

        require(block.timestamp <= depositedAt, "Time Over!");
        if (msg.value > highestDeposit) {
            highestDepositer = msg.sender;
            highestDeposit = msg.value;
            depositedAt = block.timestamp + 1 hours;
        }
    }

    function claimPrize() public {
        // your code here
        require(block.timestamp > depositedAt, "Time Not Over!");
        require(msg.sender == highestDepositer, "Not Authorised!");

        address winner = highestDepositer;
        highestDepositer = address(0);
        highestDeposit = 0;
        (bool success, ) = payable(winner).call{value: address(this).balance}(
            ""
        );
        require(success, "Failed!");
    }
}
