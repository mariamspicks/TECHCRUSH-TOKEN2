// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Token2} from "../src/Token2.sol";
import {Script} from "../lib/forge-std/src/Script.sol";


contract Token2SScript is Script {
    Token2 public token;

    function run() external {
        vm.startBroadcast(); 
        token = new Token2 ("MARIAM", "MAM");

        vm.stopBroadcast();
    }
}

