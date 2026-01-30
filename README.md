# NftWithCompliance

## About the project

The project consists of an NFT contract that is compliant with the KYC_NSFW standard. It uses zk-SNARKs to verify the age of the user before minting the NFT.

## How to run the project

### Install the dependencies

Run the following command in the root directory:

`npm install`

> Note: This will install the dependencies for the aztec, noir and ethers

The versions used are:

- aztec: 3.0.0-nightly.20260102
- noir: 1.0.0-beta.18
- ethers: 6.16.0

It's very important to have the correct versions of the dependencies installed in your machine, otherwise the project will not work, because compatibility issues between versions.

### Compile the contracts

Run the following command in the `contracts` directory:

`forge build`
