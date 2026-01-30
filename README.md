# NftWithCompliance

## About the project

The project consists of an NFT contract that is compliant with the KYC_NSFW standard. It uses zk-SNARKs to verify the age of the user before minting the NFT.

> Note: This project is a proof of concept and is not intended for production use.
> Note: This project has enabled the ffi feature in foundry.toml, which allows the use of external libraries.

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

### Compile the circuit

Run the following command in the `circuit` directory:

`nargo compile`

Once you have run the command, you will see a `target` directory in the `circuit` directory. This directory contains the compiled circuit.

Then you have to generate the verification key with the following command:

`bb write_vk --verifier_target evm -b ./target/circuit.json -o ./target`

Finally you have to generate a solidity verifier with the following command:

`bb write_solidity_verifier --verifier_target evm -k ./target/vk -o ../contracts/src/Verifier.sol`

It will replace the solidity verifier in the `contracts` directory.

### Compile the contracts

Run the following command in the `contracts` directory:

`forge build`

## Test

Run the following command in the `contracts` directory:

`forge test`
