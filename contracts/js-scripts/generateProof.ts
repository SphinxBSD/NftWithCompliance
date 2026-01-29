import {Noir} from "@noir-lang/noir_js";
import { ethers } from "ethers";
import { UltraHonkBackend, Barretenberg } from "@aztec/bb.js";

import path from "path";
import { fileURLToPath } from "url";

import fs from "fs";

// Robust path to the circuit file
const currentScriptDir = path.dirname(fileURLToPath(import.meta.url));
const relativeCircuitPath = "../../circuit/target/circuit.json";
const circuitPath = path.resolve(currentScriptDir, relativeCircuitPath);

// Read the circuit JSON file
const circuitFileContent = fs.readFileSync(circuitPath, "utf-8");

// Parse the circuit JSON file
const circuit = JSON.parse(circuitFileContent);


// get the circuit file with the bytecode
// initialize Noir with the circuit
// initialize the backend using the circuit bytecode
// create the inputs
// execute the circuit with the inputs to create the witness
// generate the proof (using the backend) with the witness
// return the proof

export default async function generateProof() {
    const circuitAbsolutePath = path.resolve(
        path.dirname(fileURLToPath(import.meta.url)),
        "../../circuit/target/circuit.json"
    );
    const circuitFileContent = fs.readFileSync(circuitAbsolutePath, "utf-8");
    const circuitData = JSON.parse(circuitFileContent);

    const inputsArray = process.argv.slice(2);

    try {
        const api = await Barretenberg.new({ threads: 1 });
        // 1. Initialize Noir with the circuit definition
        const noir = new Noir(circuitData);
        await noir.init();

        // 2. Initialize the backend with the circuit bytecode
        const backend = new UltraHonkBackend(circuitData.bytecode, api);

        // 3. Prepare the inputs
        const inputs = {
            age: inputsArray[0],
            threshold: inputsArray[1]
        }

        // 4. Execute the circuit with the inputs to generate the witness
        const {witness} = await noir.execute(inputs);

        // 5. Temporaly suppress console.log from the backend during proof generation
        // Some backends might produce verbose logs. This ensure clean output for FFI
        const originalLog = console.log;
        console.log = () => {};

        // 6. Generate the proof using the backend and the witness
        const {proof} = await backend.generateProof(witness, {verifierTarget: 'evm'});

        // Write the raw proof to a file for Foundry tests
        const proofOutputPath = path.resolve(currentScriptDir, "../../circuit/target/proof");
        fs.writeFileSync(proofOutputPath, proof);

        // 7. Restore console.log
        console.log = originalLog;

        // 8. ABI encode the proof for smart contract consumption
        const proofEncoded = ethers.AbiCoder.defaultAbiCoder().encode(
            ["bytes"],
            [proof]
        );
        // console.log("Proof encoded for contract");
        // console.log(proofEncoded);

        return proofEncoded;

    } catch (error) {
        console.error("Error generating proof:", error);
        throw error;
    }
}

(async () => {
    generateProof()
    .then((res) => {
      process.stdout.write(res);
      process.exit(0);
    })
    .catch((error) => {
      console.error(error);
      process.exit(1);
    });
})();