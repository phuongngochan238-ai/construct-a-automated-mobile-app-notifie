Solidity

pragma solidity ^0.8.0;

import "https://github.com/OpenZeppelin/openzeppelin-solidity/contracts/math/SafeMath.sol";

contract AutomatedNotifier {
    using SafeMath for uint256;

    address private owner;
    mapping (address => uint256) public userPushTokens;
    mapping (address => uint256) public userNotificationCount;

    constructor() public {
        owner = msg.sender;
    }

    function registerUser(address _userAddress) public {
        require(msg.sender == owner, "Only owner can register users");
        userPushTokens[_userAddress] = 1;
        userNotificationCount[_userAddress] = 0;
    }

    function triggerNotification(address _userAddress, string memory _notificationMessage) public {
        require(userPushTokens[_userAddress] > 0, "User is not registered");
        userNotificationCount[_userAddress] = userNotificationCount[_userAddress].add(1);
        // Send push notification to user using _notificationMessage
        // For demonstration purposes, we'll just log the notification
        emit LogNotification(_userAddress, _notificationMessage);
    }

    function getNotificationCount(address _userAddress) public view returns (uint256) {
        return userNotificationCount[_userAddress];
    }

    event LogNotification(address indexed userAddress, string notificationMessage);
}