// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

struct Ask {
    address user;
    uint256 size;
    string orderId;
    bytes signature;
}

struct Bid {
    address user;
    uint256 size;
    string orderId;
    bytes signature;
}

struct Trade {
    Ask[] asks;
    Bid[] bids;
    uint256 totalSize;
    uint256 unitPrice;
    address baseToken;
    address quoteToken;
    uint256 tokenId;
    TokenType baseTokenType;
    TokenType quoteTokenType;
}

enum TokenType {
    NATIVE, // 0
    ERC20, // 1
    ERC1155 // 2
}
