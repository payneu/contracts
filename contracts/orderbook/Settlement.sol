// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/token/ERC1155/IERC1155.sol";
import {ERC1155Holder} from "@openzeppelin/contracts/token/ERC1155/utils/ERC1155Holder.sol";
import "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";
import "@openzeppelin/contracts/utils/cryptography/MessageHashUtils.sol";

import {Ask, Bid, Trade, TokenType} from "./lib/SettlementLib.sol";

contract Settlement is ERC1155Holder {
    using ECDSA for bytes32;
    using MessageHashUtils for bytes;

    event TradeExecuted(
        address indexed buyer,
        address indexed seller,
        uint256 size,
        uint256 unitPrice,
        uint256 totalValue
    );

    function verifySignature(
        string memory message,
        bytes memory signature,
        address signer
    ) public pure returns (bool) {
        bytes32 messageHash = bytes(message).toEthSignedMessageHash();
        address recoveredSigner = messageHash.recover(signature);
        return recoveredSigner == signer;
    }

    // token type = 1 = ERC-20
    // token type = 2 = ERC-1155
    function executeTrade(Trade calldata trade) public {
        for (uint256 index = 0; index < trade.asks.length; index++) {
            // require(
            //     verifySignature(
            //         trade.asks[index].orderId,
            //         trade.asks[index].signature,
            //         trade.asks[index].user
            //     ),
            //     "Signature is invalid"
            // );

            if (trade.baseTokenType == TokenType.ERC20) {
                IERC20(trade.baseToken).transferFrom(
                    trade.asks[index].user,
                    address(this),
                    trade.asks[index].size
                );
            } else if (trade.baseTokenType == TokenType.ERC1155) {
                // safeTransferFrom(from, to, id, amount, data)
                IERC1155(trade.baseToken).safeTransferFrom(
                    trade.asks[index].user,
                    address(this),
                    trade.tokenId,
                    trade.asks[index].size,
                    ""
                );
            } else {
                revert("Base token type is unknown");
            }
        }
        for (uint256 index = 0; index < trade.bids.length; index++) {
            // TODO: factor in the decimal place of the token (assuming decimal is 18)
            uint256 toTransfer = (trade.bids[index].size * trade.unitPrice) /
                1000000000000000000;
            // require(
            //     verifySignature(
            //         trade.bids[index].orderId,
            //         trade.bids[index].signature,
            //         trade.bids[index].user
            //     ),
            //     "Signature is invalid"
            // );

            if (trade.quoteTokenType == TokenType.ERC20) {
                IERC20(trade.quoteToken).transferFrom(
                    trade.bids[index].user,
                    address(this),
                    toTransfer
                );
            } else if (trade.quoteTokenType == TokenType.ERC1155) {
                IERC1155(trade.quoteToken).safeTransferFrom(
                    trade.bids[index].user,
                    address(this),
                    trade.tokenId,
                    toTransfer,
                    ""
                );
            } else {
                revert("Quote token type is unknown");
            }
        }

        // process sellers to receive the quoteToken
        for (uint256 index = 0; index < trade.asks.length; index++) {
            uint256 receiveAmount = (trade.unitPrice * trade.asks[index].size) /
                1000000000000000000;
            if (trade.quoteTokenType == TokenType.ERC20) {
                IERC20(trade.quoteToken).transfer(
                    trade.asks[index].user,
                    receiveAmount
                );
            } else if (trade.quoteTokenType == TokenType.ERC1155) {
                IERC1155(trade.quoteToken).safeTransferFrom(
                    trade.asks[index].user,
                    address(this),
                    trade.tokenId,
                    receiveAmount,
                    ""
                );
            } else {
                revert("Quote token type is unknown");
            }
        }

        for (uint256 index = 0; index < trade.bids.length; index++) {
            if (trade.baseTokenType == TokenType.ERC20) {
                IERC20(trade.baseToken).transfer(
                    trade.bids[index].user,
                    trade.bids[index].size
                );
            } else if (trade.baseTokenType == TokenType.ERC1155) {
                IERC1155(trade.baseToken).safeTransferFrom(
                    address(this),
                    trade.bids[index].user,
                    trade.tokenId,
                    trade.bids[index].size,
                    ""
                );
            } else {
                revert("Base token type is unknown");
            }
        }
    }
}
