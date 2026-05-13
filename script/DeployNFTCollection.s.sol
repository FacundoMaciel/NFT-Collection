// SPDX-License-Identifier: MIT

pragma solidity 0.8.24;

import {Script} from "forge-std/Script.sol";
import {BANFTCollection} from "../src/BANFTCollection.sol";

contract DeployNFTCollection is Script {
    function run() external returns (BANFTCollection) {
        uint256 deployerPrivateKey = vm.envUint("DEPLOYER_PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        string memory name_ = "BANFT NFT";
        string memory symbol_ = "BANFT";
        uint256 totalSupply_ = 2;
        string memory baseUri_ = "ipfs://bafybeic2zgljaqbz5jo2rnt6hekbvszwgafhhq7xwukkpas7isj2w347bi/";

        BANFTCollection nftcollection = new BANFTCollection(name_, symbol_, totalSupply_, baseUri_);

        vm.stopBroadcast();
        return nftcollection;
    }
}
