// SPDX-License-Identifier: BUSL-1.1
pragma solidity ^0.8.13;

contract CodeSize {
    /**
     * The challenge is to create a contract whose runtime code (bytecode) size is greater than 1kb but less than 4kb
     */

    function f1(uint x) public pure returns (uint) {
        return x + 1;
    }
    function f2(uint x) public pure returns (uint) {
        return x + 2;
    }
    function f3(uint x) public pure returns (uint) {
        return x + 3;
    }
    function f4(uint x) public pure returns (uint) {
        return x + 4;
    }
    function f5(uint x) public pure returns (uint) {
        return x + 5;
    }
    function f6(uint x) public pure returns (uint) {
        return x + 6;
    }
    function f7(uint x) public pure returns (uint) {
        return x + 7;
    }
    function f8(uint x) public pure returns (uint) {
        return x + 8;
    }
    function f9(uint x) public pure returns (uint) {
        return x + 9;
    }
    function f10(uint x) public pure returns (uint) {
        return x + 10;
    }

    function loop(uint x) public pure returns (uint) {
        uint sum;
        for (uint i = 0; i < 50; i++) {
            sum += x + i;
        }
        return sum;
    }
}
