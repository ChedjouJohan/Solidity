// Get funds from users
// Withdraw funds
// Set a minimum funding value in USD

// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

contract FundMe {

    uint256 public minimumUsd = 5;
    

    function fund() public payable {
        // Allow users to send $
        // Have a minimum $ sent
        require(msg.value >= minimumUsd, "didn't send enough ETH"); //1e18 = 1ETH = 1 * 10 ** 18 wei
    }

    function withdraw() public {}
}
