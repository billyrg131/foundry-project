// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

library PriceConverter {
    function getPriceOfETHInUSD(AggregatorV3Interface pricefeed) internal view returns (uint256) {
        (, int256 answer,,,) = pricefeed.latestRoundData();
        return uint256(answer * 1e10);
    }

    function getPriceOfBTCInETH() internal view returns (uint256) {
        AggregatorV3Interface pricefeed = AggregatorV3Interface(0x5fb1616F78dA7aFC9FF79e0371741a747D2a7F22);
        (, int256 answer,,,) = pricefeed.latestRoundData();
        return uint256(answer * 1e10);
    }

    function getVersion() internal view returns (uint256) {
        return AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306).version();
    }

    function getConversionRate(uint256 ethAmount, AggregatorV3Interface pricefeed) internal view returns (uint256) {
        uint256 ethPrice = getPriceOfETHInUSD(pricefeed);
        uint256 ethAmountInUsd = (ethPrice * ethAmount) / 1e18;
        return ethAmountInUsd;
    }
}
