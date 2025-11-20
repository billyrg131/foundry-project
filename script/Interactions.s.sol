// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {Script, console} from "forge-std/Script.sol";
import {DevOpsTools} from "foundry-devops/src/DevOpsTools.sol";
import {FundMe} from "../src/FundMe.sol";

contract FundFundMe is Script {
    uint256 constant SEND_VALUE = 10 ether;
    address mostRecentlyDeployed;
    uint256 chainId = block.chainid;

    function fundFundMe(address recentlyDeployed) public {
        vm.startBroadcast();
        FundMe(payable(recentlyDeployed)).fund{value: SEND_VALUE}();
        console.log("Funded FundMe with %s", SEND_VALUE);
        vm.stopBroadcast();
    }

    function run() external {
        mostRecentlyDeployed = DevOpsTools.get_most_recent_deployment(
            "FundMe",
            chainId
        );

        fundFundMe(mostRecentlyDeployed);
    }
}

contract WithdrawFundMe is Script {
    address mostRecentlyDeployed;
    uint256 chainId = block.chainid;

    function withdrawFundMe(address recentlyDeployed) public {
        vm.startBroadcast();
        FundMe(payable(recentlyDeployed)).withdraw();
        vm.stopBroadcast();
    }

    function run() external {
        mostRecentlyDeployed = DevOpsTools.get_most_recent_deployment(
            "FundMe",
            chainId
        );

        withdrawFundMe(mostRecentlyDeployed);
    }
}
