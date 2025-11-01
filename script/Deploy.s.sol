// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "forge-std/Script.sol";
import "./Counter.s.sol";

contract DeployMyFirstSmartContract is Script{
    function run() external{
        // 1. 从环境变量获取部署者私钥（Anvil 预资助账户的私钥）
        // uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        uint256 deployerPrivateKey = 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80;
        // 2. 用私钥模拟部署者身份（“prank”模式）
        vm.startBroadcast(deployerPrivateKey);

        // 3. deploy contract
        new Counter();

        // 4. 结束模拟
        vm.stopBroadcast();
    }
}