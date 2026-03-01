// SPDX-License-Identifier: BUSL-1.1
pragma solidity ^0.8.13;

contract OneWeekLockup {
    /**
     * In this exercise you are expected to create functions that let users deposit ether
     * Users can also withdraw their ether (not more than their deposit) but should only be able to do a week after their last deposit
     * Consider edge cases by which users might utilize to deposit ether
     *
     * Required function
     * - depositEther()
     * - withdrawEther(uint256 )
     * - balanceOf(address )
     */
    mapping(address => uint256) public deposit;
    mapping(address => uint256) public lockPeriod;

    function balanceOf(address user) public view returns (uint256) {
        // return the user's balance in the contract
        return deposit[user];
    }

    function depositEther() external payable {
        /// add code here
        deposit[msg.sender] += msg.value;
        lockPeriod[msg.sender] = block.timestamp + 7 days;
    }

    function withdrawEther(uint256 amount) external {
        /// add code here
        require(block.timestamp > lockPeriod[msg.sender]);
        require(amount <= deposit[msg.sender]);
        //check whether user has balance for withdraw
        uint256 withdrawAmt = deposit[msg.sender];
        deposit[msg.sender] = 0;
        (bool success, ) = payable(msg.sender).call{value: withdrawAmt}("");
        require(success);
    }
}
