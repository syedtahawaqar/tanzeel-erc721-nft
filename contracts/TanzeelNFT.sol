// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";

contract TanzeelNFT is ERC721 {
    uint256 public nextTokenId = 1;

    constructor() ERC721("Tanzeel Cards", "TNC") {}

    function mint(address to) public returns (uint256) {
        uint256 tokenId = nextTokenId;
        nextTokenId += 1;
        _mint(to, tokenId);
        return tokenId;
    }
}
