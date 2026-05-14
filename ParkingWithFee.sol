// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Parking {

    uint public constant totalSlots = 5;
    uint public constant ratePerHour = 1 ether;

    struct Slot {
        address user;
        uint time;
    }

    mapping(uint => Slot) public slotinfo;

    function park(uint s) external {
        require(s < totalSlots, "Invalid");
        require(slotinfo[s].user == address(0), "Occupied");

        slotinfo[s] = Slot(msg.sender, block.timestamp);
    }

    function leave(uint s) external payable {

        Slot memory p = slotinfo[s];

        require(s < totalSlots, "Invalid");
        require(p.user == msg.sender, "Not owner");

        uint hrs = (block.timestamp - p.time) / 3600;

        if (hrs == 0) hrs = 1;

        require(
            msg.value >= hrs * ratePerHour,
            "Low fee"
        );

        delete slotinfo[s];
    }

    function status(uint s)
        external
        view
        returns(string memory)
    {
        return slotinfo[s].user == address(0)
            ? "Available"
            : "Occupied";
    }
}