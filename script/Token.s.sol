// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.32;

import {Script, console} from "forge-std/Script.sol";
import {PredexToken} from "../src/Token.sol";

contract TokenScript is Script {
    PredexToken public token;

    function setUp() public {}

    function run() public {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        address setupAddress = vm.addr(uint256(vm.envBytes32("PRIVATE_KEY")));

        console.log("Connected to wallet ", setupAddress);

        vm.startBroadcast(deployerPrivateKey);

        token = new PredexToken();

        console.log("Token address ", address(token));

        vm.stopBroadcast();
    }
}
