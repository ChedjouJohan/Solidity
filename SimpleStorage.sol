// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract SimpleStorage {
	//favoriteNumber initialized to zero

	uint256 myFavoriteNumber; //0

	uint256[] listOfFavoriteNumbers;

	struct Person {
		uint256 favoriteNumber;
		string name;
	}

	Person[] public listOfPeople;

	Person public myFriend = Person(7, "Pat");

	function store(uint256 _favoriteNumber) public {
		myFavoriteNumber = _favoriteNumber;
	}

	//view, pure
	function retrieve() public view returns(uint256) {
		return myFavoriteNumber;
	}

	function addPerson(string memory _name, uint256 _favoriteNumber) public {
		listOfPeople.push(Person(_favoriteNumber, _name));
	}
}
