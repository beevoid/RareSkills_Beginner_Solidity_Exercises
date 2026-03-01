// SPDX-License-Identifier: BUSL-1.1
pragma solidity ^0.8.13;

contract TimelockEscrow {
    address public seller;

    /**
     * The goal of this exercise is to create a Time lock escrow.
     * A buyer deposits ether into a contract, and the seller cannot withdraw it until 3 days passes. Before that, the buyer can take it back
     * Assume the owner is the seller
     */

    constructor() {
        seller = msg.sender;
    }
    mapping(address => uint256) public deposited;

    uint256 locked;
    bool isActive;

    /**
     * creates a buy order between msg.sender and seller
     * escrows msg.value for 3 days which buyer can withdraw at anytime before 3 days but afterwhich only seller can withdraw
     * should revert if an active escrow still exist or last escrow hasn't been withdrawn
     */
    function createBuyOrder() external payable {
        // your code here
        require(!isActive, "Escrow Active!");
        locked = block.timestamp + 3 days;
        deposited[msg.sender] = msg.value;
        isActive = true;
    }

    /**
     * allows seller to withdraw after 3 days of the escrow with @param buyer has passed
     */
    function sellerWithdraw(address buyer) external {
        // your code here
        require(block.timestamp > locked, "Time Not Over!");
        isActive = false;
        uint256 amt = deposited[buyer];
        deposited[buyer] = 0;
        (bool success, ) = payable(seller).call{value: amt}("");
        require(success);
    }

    /**
     * allows buyer to withdraw at anytime before the end of the escrow (3 days)
     */
    function buyerWithdraw() external {
        // your code here
        require(block.timestamp < locked, "Escrow Not Active!");
        isActive = false;
        uint256 amt = deposited[msg.sender];
        deposited[msg.sender] = 0;
        (bool success, ) = payable(msg.sender).call{value: amt}("");
        require(success);
    }

    // returns the escrowed amount of @param buyer
    function buyerDeposit(address buyer) external view returns (uint256) {
        // your code here
        return deposited[buyer];
    }
}
