// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";

// Assignment 5: simple ERC-721 NFT
contract TanzeelNFT is ERC721 {
    // Next NFT number. It starts from 1
    uint256 public nextTokenId = 1;

    // NFT name is Tanzeel Cards and symbol is TNC
    constructor() ERC721("Tanzeel Cards", "TNC") {}

    // Make one new NFT with a new number
    function mint(address to) public returns (uint256) {
        uint256 tokenId = nextTokenId;
        nextTokenId += 1;
        _mint(to, tokenId);
        return tokenId;
    }
}
