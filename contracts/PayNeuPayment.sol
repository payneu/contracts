// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;
import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract PayNeuPayment {
    function transferToken(
        address from,
        address to,
        uint256 amount,
        address paymentToken
    ) public {
        IERC20(paymentToken).transferFrom(from, to, amount);
        // TODO: process rewards
    }
}
