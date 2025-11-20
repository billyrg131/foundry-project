// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";
import {PriceConverter} from "./PriceConverter.sol";

// gas used when deploying contract without constant or immutable variables - 783352 gas
// gas used when deploying contract with ,, ,, - 763003 gas
// saved 20349 gas

// execution gas cost when MINIMUM_USD is constant - 303 gas
// execution gas cost when MINIMUM_USD isnt ,, ,, - 2402 gas

error FundMe__NotOwner();

contract FundMe {
    uint256 public constant MINIMUM_USD = 5e18;

    address[] private s_funders;
    mapping(address => uint256) private s_addressToAmountFunded;

    using PriceConverter for uint256;

    address private immutable i_owner;
    AggregatorV3Interface private s_priceFeed;

    modifier onlyOwner() {
        // require(msg.sender == i_owner);
        if (msg.sender != i_owner) revert FundMe__NotOwner();
        _;
    }

    constructor(address priceFeed) {
        i_owner = msg.sender;
        s_priceFeed = AggregatorV3Interface(priceFeed);
    }

    function fund() public payable {
        require(
            msg.value.getConversionRate(s_priceFeed) > MINIMUM_USD,
            "Didnt send enough ETH"
        );
        s_funders.push(msg.sender);
        s_addressToAmountFunded[msg.sender] =
            s_addressToAmountFunded[msg.sender] +
            msg.value;
    }

    function cheaperWithdraw() public onlyOwner {
        // read state variables in memory is more gas efficient
        uint256 fundersLen = s_funders.length;

        for (uint256 funderIndex = 0; funderIndex < fundersLen; funderIndex++) {
            address funder = s_funders[funderIndex];
            s_addressToAmountFunded[funder] = 0;
        }

        s_funders = new address[](0);
        (bool callSuccess, ) = payable(msg.sender).call{
            value: address(this).balance
        }("");
        require(callSuccess, "Call method failed");
    }

    function withdraw() public onlyOwner {
        // for loop - iterates through funders address type array, and
        // sets amount for each funder in addressToAmountNeeded mapping to zero
        for (
            uint256 funderIndex = 0;
            funderIndex < s_funders.length; // reading variables instorage becomes more gas expensive
            funderIndex++
        ) {
            address funder = s_funders[funderIndex];
            s_addressToAmountFunded[funder] = 0;
        }

        // resetting funders to an array of zero size
        s_funders = new address[](0);
        //withdraw all funds
        /*
        //transfer
        payable(msg.sender).transfer(address(this).balance);
        //send
        bool sendSuccess = payable(msg.sender).send(address(this).balance);
        require(sendSuccess, "Send method failed");
        */
        //call
        (bool callSuccess, ) = payable(msg.sender).call{
            value: address(this).balance
        }("");
        require(callSuccess, "Call method failed");
    }

    function getVersion() public view returns (uint256) {
        return s_priceFeed.version();
    }

    /*
        view/pure functions (getters)
    */

    function getAddressToAmountFunded(
        address fundingAddress
    ) external view returns (uint256) {
        return s_addressToAmountFunded[fundingAddress];
    }

    function getFunder(uint256 index) external view returns (address) {
        return s_funders[index];
    }

    function getOwner() external view returns (address) {
        return i_owner;
    }

    function getPriceFeed() external view returns (AggregatorV3Interface) {
        return s_priceFeed;
    }
}
