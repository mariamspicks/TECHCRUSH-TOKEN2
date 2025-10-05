// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30; 

import {Token2} from "../src/Token2.sol";
import {Script} from "../lib/forge-std/src/Script.sol";
import {Test} from "../lib/forge-std/src/Test.sol";
import {console} from "../lib/forge-std/src/console.sol";
import {StdCheats} from "../lib/forge-std/src/StdCheats.sol";
import {Token2SScript} from "../script/Token2Script.s.sol";

contract TestToken2 is Test {
    Token2 public token;
    Token2SScript public deployer;
    address public deployerAddress = makeAddr("deployer");
    address public sender1 = makeAddr("sender1");
    address public receiver1 = makeAddr("receiver1");

    function setUp() public {
        vm.startPrank(deployerAddress); 
        token = new Token2 ("MARIAM", "MAM");
        console.log("the new token is:", address(token));
        deployer = new Token2SScript();
        console.log("the new deployer is:", address(deployer));

        vm.deal(sender1, 1 ether);
        vm.deal(receiver1, 1 ether);

        token.transfer(sender1, 30 ether);

        vm.stopPrank();

    }

    function testTransfer() public {
        vm.startPrank(deployerAddress);
        token.transfer(receiver1, 1 ether);
        vm.stopPrank();
    }

    function testBalanceOf() public view {
       uint256 deployerBalance = token.balanceOf(deployerAddress);

       uint256 senderBalance = token.balanceOf(sender1);

       uint256 receiverBalance = token.balanceOf(receiver1);

       console.log("deployerBalance is:", deployerBalance);
       console.log("senderBalance is:", senderBalance);
       console.log("receiverBalance is:", receiverBalance);

    }

    function testAllowance() public {
    address ade = makeAddr("ade");
    vm.prank(sender1);
    token.approve(ade, 1 ether);
    vm.stopPrank;

    vm.startPrank(ade);
    token.transferFrom(sender1, receiver1, 1 ether);
    vm.stopPrank();


    uint256 receiverBalance = token.balanceOf(receiver1);
    console.log("the amount in my receiver address is", receiverBalance);
    uint256 senderBalance = token.balanceOf(sender1);
    console.log("senderBalance is:", senderBalance);

    }

}