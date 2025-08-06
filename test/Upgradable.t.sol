// SPDX-License-Identifier: MIT

pragma solidity ^0.8.24;

import "forge-std/Test.sol";
import "../src/DelegateCall.sol";

contract UpgradableTest is Test {
    A public a;
    B public b;

    function setUp() public {
        a = new A();
        b = new B();
    }

    function testDelegateCall() public {
        a.setVars{value: 1 ether}(address(b), 123);
        assertEq(a.num(), 123);
        assertEq(a.value(), 1 ether);
        assertEq(a.sender(), address(this));
    }
}
