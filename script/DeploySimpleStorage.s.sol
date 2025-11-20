// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Script} from "forge-std/Script.sol";
import {SimpleStorage} from "../src/SimpleStorage.sol";

contract DeploySimpleStorage is Script {
    function run() external returns (SimpleStorage) {
        vm.startBroadcast();
        SimpleStorage simpleStorage = new SimpleStorage();
        vm.stopBroadcast();

        return simpleStorage;
    }
}

// deploying a smart contract locally on Anvil using forge create with --rpc-url & --interactive flags
// forge create SimpleStorage --rpc-url http://127.0.0.1:8545 --interactive
// this command doesnt expose any private key belonging to Anvil accounts
// forge create SimpleStorage --interactive

// Deploy SimpleStorage contract on Anvil local chain with private key exposed in CLI
// forge script script/DeploySimpleStorage.s.sol --rpc-url http://127.0.0.1:8545 --broadcast --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80

// convert hex 0xb34fb to decimal using cast --to-base
// cast --to-base 0xb34fb dec

// Ethsign has a feature that encrypts the private key associated with real funds into a .keystore file.

// NEVER USE .ENV TO STORE PRIVATE KEYS ASSOCIATED WITH MAINNET FUNDS
// encrypt private key using cast wallet
// cast wallet import defaultKey --interactive

// deploy contract to Anvil local chain without exposing private key
// forge script script/DeploySimpleStorage.s.sol:DeploySimpleStorage --rpc-url http://localhost:8545 --account defaultKey --sender 0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266 --broadcast -vvvv

// list wallets created using cast
// cast wallet list

// check keystore account
// cd .foundry/keystores && ls

// interacting with smart contract using cast send
// by signing and send a transaction to depoyed contract on Anvil
// cast send 0x5fbdb2315678afecb367f032d93f642f64180aa3 "store(uint256)" 2000 --rpc-url $ANVIL_RPC_URL --private-key $ANVIL_PRIVATE_KEY

// read information from deployed contract on Anvil local chain
// cast call 0x5fbdb2315678afecb367f032d93f642f64180aa3 "retrieve()"

// deploy a smart contract on Sepolia testnet
// forge script script/DeploySimpleStorage.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast

// INSTALLATION STEPS FOR FOUNDRY-ZKSYNC

// clone github repo from matterlabs/foundry-zksync
// git clone https://github.com/matter-labs/foundry-zksync.git

// change folder to cloned github repo
// cd foundry-zksync

// install foundry-zksync using the installation script below
// cd /tmp && curl -L https://raw.githubusercontent.com/matter-labs/foundry-zksync/main/install-foundry-zksync | bash

// deploy zksync local node using foundry-zksync
// start/stop Docker daemon
// sudo systemctl start docker / sudo systemctl stop docker

// setting up local zkSync test node
// npx zksync-cli dev config

// start configured environment
// npx zksync-cli dev start

// checking running containers in Docker
// docker ps

// reset to vanilla foundry
// foundryup

// zkSync local deploy
// forge create src/SimpleStorage.sol:SimpleStorage --rpc-url $ANVIL_ZKSYNC_RPC_URL --private-key $ANVIL_ZKSYNC_KEY --legacy --zksync
