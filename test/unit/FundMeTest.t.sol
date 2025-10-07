// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test} from "forge-std/Test.sol";
import {FundMe} from "../../src/FundMe.sol";
import {MockV3Aggregator} from "@chainlink/contracts/src/v0.8/tests/MockV3Aggregator.sol";
contract FundMeTest is Test {
    FundMe fundMe;
    MockV3Aggregator mockV3;

    receive() external payable {}

    address USER = makeAddr("user");
    uint256 constant SEND_VALUE = 0.1 ether;
    uint256 constant STARTING_BALANCE = 10 ether;
    uint256 constant GAS_PRICE = 1;
    address constant SEPOLIA_FEED = 0x694AA1769357215DE4FAC081bf1f309aDC325306; // Replace with actual feed if diff
    address constant MAINNET_FEED = 0x5f4eC3Df9cbd43714FE2740f5E3616155c5b8419;

    
    function setUp() external {
        if (block.chainid == 11155111) {
            // Sepolia fork
            fundMe = new FundMe(SEPOLIA_FEED);
        } else if (block.chainid == 1) {
            // Mainnet fork
            fundMe = new FundMe(MAINNET_FEED);
        } else {
            // Local tests
            mockV3 = new MockV3Aggregator(8, 2000e8);
            fundMe = new FundMe(address(mockV3));
            vm.deal(USER, STARTING_BALANCE);
        }
    }

    function testMinimumDollarIsFive() public view {
        assertEq(fundMe.MINIMUM_USD(), 5e18);
    }

    function testOwnerIsDeployer() public view {
        assertEq(fundMe.getOwner(), address(this));
    }

      function testPriceFeedVersionIsAccurate() public view {
        if (block.chainid == 11155111) {
            uint256 version = fundMe.getVersion();
            assertEq(version, 4);
        } else if (block.chainid == 1) {
            uint256 version = fundMe.getVersion();
            assertEq(version, 6);
        }
  }       


    function testFundFailsWithoutEnoughETH() public {
        vm.expectRevert(); // The next line, should revert the transaction
        //assert(this tx fails/reverts)
        fundMe.fund();
    }

    function testFundUpdatesFundedDataStructure() public {
        vm.prank(USER);

        fundMe.fund{value: SEND_VALUE}();
        uint256 amountFunded = fundMe.getAddressToAmountFunded(USER);
        assertEq(amountFunded, SEND_VALUE);

    }

    function testAddsFunderToArrayOfFunders() public {
        vm.prank (USER);
        fundMe.fund{value: SEND_VALUE}();

        address funder = fundMe.getFunder(0);
        assertEq(funder, USER);
  }
    modifier funded() {
        vm.prank(USER);
        fundMe.fund{value: SEND_VALUE}();
        _;
    }



    function testOnlyOwnerCanWithdraw () public funded {
        vm.prank(USER);
        vm.expectRevert();
        fundMe.withdraw();

    }

    function testWithDrawWithASingleFunder() public funded {
        //arrange
        address owner = fundMe.getOwner();
        uint256 startingOwnerBalance = fundMe.getOwner().balance;
        uint256 startingFundMeBalance = address(fundMe).balance;

        assertEq(startingFundMeBalance, SEND_VALUE);

        //act
        vm.prank(fundMe.getOwner());
        fundMe.withdraw();

        //assert

        uint256 endingOwnerBalance = fundMe.getOwner().balance;
        uint256 endingFundMeBalance = address(fundMe).balance;
        assertEq(endingFundMeBalance, 0);
        assertEq(startingFundMeBalance + startingOwnerBalance, endingOwnerBalance);

    }
    
    function testWithdrawFromMultipleFunders() public funded {
        uint160 numberOfFunders = 10;
        uint160 startingFundersIndex = 1;

        for(uint160 i = startingFundersIndex; i < numberOfFunders; i++){
            hoax(address(i), SEND_VALUE);
            fundMe.fund{value: SEND_VALUE}();
        } 

        uint256 startingOwnerBalance = fundMe.getOwner().balance;
        uint256 startingFundMeBalance = address(fundMe).balance;

        //act
        vm.startPrank(fundMe.getOwner());
        fundMe.withdraw();
        vm.stopPrank();


        //assert 
        assert(address(fundMe).balance == 0);
        assert(startingFundMeBalance + startingOwnerBalance == fundMe.getOwner().balance);
    }


     function testCheaperWithdrawFromMultipleFunders() public funded {
        uint160 numberOfFunders = 10;
        uint160 startingFundersIndex = 1;

        for(uint160 i = startingFundersIndex; i < numberOfFunders; i++){
            hoax(address(i), SEND_VALUE);
            fundMe.fund{value: SEND_VALUE}();
        } 

        uint256 startingOwnerBalance = fundMe.getOwner().balance;
        uint256 startingFundMeBalance = address(fundMe).balance;

        //act
        vm.startPrank(fundMe.getOwner());
        fundMe.cheaperWithdraw();
        vm.stopPrank();


        //assert 
        assert(address(fundMe).balance == 0);
        assert(startingFundMeBalance + startingOwnerBalance == fundMe.getOwner().balance);
    }

}
