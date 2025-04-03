pragma solidity ^0.8.0;

contract RERA {
    struct Property {
        uint256 id;
        string name;
        address owner;
        uint256 price;
        bool isRegistered;
        bool isSold;
    }

    struct Buyer {
        uint256 id;
        string name;
        address buyerAddress;
        uint256[] propertyIds;
    }

    uint256 public propertyCounter;
    uint256 public buyerCounter;

    mapping(uint256 => Property) public properties;
    mapping(uint256 => Buyer) public buyers;

    event PropertyRegistered(uint256 id, string name, address owner, uint256 price);
    event BuyerRegistered(uint256 id, string name, address buyerAddress);
    event PropertySold(uint256 id, address buyer);

    function registerProperty(string memory _name, uint256 _price) public {
        propertyCounter++;
        properties[propertyCounter] = Property({
            id: propertyCounter,
            name: _name,
            owner: msg.sender,
            price: _price,
            isRegistered: true,
            isSold: false
        });

        emit PropertyRegistered(propertyCounter, _name, msg.sender, _price);
    }

    function registerBuyer(string memory _name) public {
        buyerCounter++;
        buyers[buyerCounter] = Buyer({
            id: buyerCounter,
            name: _name,
            buyerAddress: msg.sender,
            propertyIds: new uint256[](0)
        });

        emit BuyerRegistered(buyerCounter, _name, msg.sender);
    }

    function buyProperty(uint256 _propertyId) public payable {
        require(properties[_propertyId].isRegistered, "Property not registered");
        require(!properties[_propertyId].isSold, "Property already sold");
        require(msg.value >= properties[_propertyId].price, "Insufficient funds");

        properties[_propertyId].isSold = true;
        properties[_propertyId].owner = msg.sender;

        for (uint256 i = 0; i < buyerCounter; i++) {
            if (buyers[i + 1].buyerAddress == msg.sender) {
                buyers[i + 1].propertyIds.push(_propertyId);
                break;
            }
        }

        emit PropertySold(_propertyId, msg.sender);
    }

    function getPropertyDetails(uint256 _propertyId) public view returns (Property memory) {
        return properties[_propertyId];
    }

    function getBuyerDetails(uint256 _buyerId) public view returns (Buyer memory) {
        return buyers[_buyerId];
    }
}