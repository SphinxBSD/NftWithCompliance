// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import {Test, console} from "forge-std/Test.sol";
import {NftWithCompliance} from "../src/NftWithCompliance.sol";
import {HonkVerifier} from "../src/Verifier.sol";

contract NftWithComplianceTest is Test {
    HonkVerifier public verifier;
    NftWithCompliance public nftWithCompliance;

    function setUp() public {
        // Deploy the Verifier contract
        verifier = new HonkVerifier();
        nftWithCompliance = new NftWithCompliance(address(verifier));
    }

    function test_SafeComplianceMint() public {
        // Mint an NFT
        nftWithCompliance.safeComplianceMint(address(this), "0x");
    }
}
