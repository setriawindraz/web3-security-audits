// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Test} from "forge-std/Test.sol";
import {SideEntranceLenderPool} from "../../src/side-entrance/SideEntranceLenderPool.sol";
import {SideEntranceAttacker} from "../../src/side-entrance/SideEntranceAttacker.sol";

contract SideEntranceTest is Test {
    SideEntranceLenderPool pool;
    SideEntranceAttacker attacker;

    function setUp() public {
        pool = new SideEntranceLenderPool();
        attacker = new SideEntranceAttacker(address(pool));
        
        // Isi pool dengan 1000 ETH
        deal(address(pool), 1000 ether);
    }

    function test_side_entrance() public {
        uint256 poolBalance = address(pool).balance;

        // Attacker eksekusi
        attacker.attack(poolBalance);

        // Pastiin pool terkuras habis (saldo 0) dan attacker dapet duitnya
        assertEq(address(pool).balance, 0);
        assertEq(address(attacker).balance, 1000 ether);
    }
}