// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

import {IVerifier} from "./Verifier.sol";

// @title NftWithCompliance
// @notice This contract is an ERC721 token that is compliant with the KYC_NSFW standard.
// @author Sphinx2001
// @dev This contract is a work in progress and is not intended for production use.
contract NftWithCompliance is ERC721, Ownable {
    IVerifier public immutable verifier;
    uint256 private _nextTokenId;

    constructor(
        address _verifier
    ) ERC721("NftWithCompliance", "NWC") Ownable(msg.sender) {
        verifier = IVerifier(_verifier);
    }

    function safeComplianceMint(
        address _to,
        bytes calldata _proof,
        bytes32[] calldata _threshold
    ) public onlyOwner returns (uint256) {
        bool proofValid = verifier.verify(_proof, _threshold);
        require(proofValid, "Invalid proof");

        uint256 tokenId = _nextTokenId++;
        _safeMint(_to, tokenId);
        return tokenId;
    }
}
