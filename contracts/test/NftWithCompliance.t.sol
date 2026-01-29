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

    function _getProof() internal returns (bytes memory _proof) {
        // get the proof from the js-scripts
        uint256 NUM_ARGS = 5;
        string[] memory inputs = new string[](NUM_ARGS);
        inputs[0] = "npx";
        inputs[1] = "tsx";
        inputs[2] = "js-scripts/generateProof.ts";
        inputs[3] = "19";
        inputs[4] = "18";

        bytes memory encodedProof = vm.ffi(inputs);

        console.log("Works fine until here");
        (_proof) = abi.decode(encodedProof, (bytes));

        console.log("Decoded proof for contract");
        // console.logBytes(_proof);
        return _proof;
    }

    function test_SafeComplianceMint() public {
        // Mint an NFT
        bytes32[] memory threshold = new bytes32[](1);
        threshold[0] = bytes32(uint256(18));
        bytes memory proof = _getProof();
        nftWithCompliance.safeComplianceMint(address(0x2), proof, threshold);
    }
}
