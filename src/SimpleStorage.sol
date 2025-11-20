// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract SimpleStorage {
    uint256 myfavoriteNum = 9;

    // uint256 type array
    uint256[] listOfFavoriteNums;

    // defined type Person from struct keyword
    struct Person {
        uint256 favoriteNum;
        string name;
    }

    // Person public p1 = Person({
    //     favoriteNum: 7,
    //     name: "Person 1"
    // });

    // created an array of type Person
    Person[] public listOfPeople;

    //mapping - prevents looping to search for specific index
    // as string name points to uint256 favoriteNum
    mapping(string => uint256) public nameToFavoriteNum;

    // this function add new Person type object into Person type array listOfPeople
    function addPerson(uint256 _favoriteNum, string memory _name) public {
        // calldata - temporary variables that cant be modified
        // memory - temporary variables that can be modified
        // storage - permanent variables that can be modified
        listOfPeople.push(Person({favoriteNum: _favoriteNum, name: _name}));

        nameToFavoriteNum[_name] = _favoriteNum;
    }

    // this function modifies state of favoriteNum
    function store(uint256 _favoriteNum) public virtual {
        myfavoriteNum = _favoriteNum;
    }

    // view - reads state from blockhian, but doesnt modify state
    // pure - both doesnt read state and modify it from the blockchain
    // View and pure functions dont spend any gas as there is no updating state from blockchain
    function retrieve() public view returns (uint256) {
        return myfavoriteNum;
    }
}
