// SPDX-License-Identifier: BUSL-1.1
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "../src/PriceIsRight.sol";

contract PriceIsRightTest is Test {
    PriceIsRight public priceIsRight;

    function setUp() public {
        priceIsRight = new PriceIsRight();
    }

    /// @dev Test that sending exactly 1 ether works
    function test_BuySuccess() public {
        vm.deal(address(this), 1 ether);
        priceIsRight.buy{value: 1 ether}();

        assertEq(address(priceIsRight).balance, 1 ether);
    }

    /// @dev Fuzz test to ensure any amount != 1 ether reverts
    function test_RevertWhenNotOneEther(uint256 amount) public {
        // Ensure the fuzzer doesn't accidentally pick 1 ether
        vm.assume(amount != 1 ether);

        // Give this contract enough ETH to make the call, otherwise it fails with OutOfFunds
        vm.deal(address(this), amount);

        // Expect the specific error message from your contract
        vm.expectRevert("Wrong Ether!");
        priceIsRight.buy{value: amount}();
    }
}
