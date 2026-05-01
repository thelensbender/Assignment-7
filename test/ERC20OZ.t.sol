// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Test} from "../lib/forge-std/src/Test.sol"; 
import {console} from "../lib/forge-std/src/console.sol";

import "../src/ERC20OZ.sol"; // Import the contract to be tested

contract TestERC20OZ is Test {
   // Creating actors
   address Daniel = makeAddr("Daniel");
   address Bola = makeAddr("Bola");

   ERC20OZ public deployedContract;
   function setUp() public {
      vm.startPrank(Daniel);
      deployedContract = new ERC20OZ("thelensbender", "TLB");
      vm.stopPrank();
   }

   // This function validates the name of the token
   function testTokenName() public view{
      assertEq(deployedContract.s_name(), "thelensbender");
   }

   // This function validates the symbol of the token
   function testTokenSymbol() public view{
      assertEq(deployedContract.s_symbol(), "TLB");
   }

   // This function validates the minted token
   function testMintedTokens() public view{
      assertEq(deployedContract.balanceOf(address(deployedContract)), 10000000000);
   }

   // This function validates the owner of the contract
   function testOwner() public view{
      assertEq(deployedContract.owner(), Daniel);
   }

   // This function mints token called by owner ONLY
   function testMintToOwner() public {
      vm.startPrank(Daniel);
      assertEq(deployedContract.owner(), Daniel);
      deployedContract.mint(100000000, Daniel);

      assertEq(deployedContract.balanceOf(Daniel), 100000000);
      vm.stopPrank();
   }

   // This function checks if tokenn can be transferred to another account
   function testMintAnotherAccount() public  {
      vm.startPrank(Daniel);
      assertEq(deployedContract.owner(), Daniel);
      deployedContract.mint(100000000, Bola);
      assertEq(deployedContract.balanceOf(Bola), 100000000);
      vm.stopPrank();
   }


   // This function checks the balance after  burning token from the contract
      function testBurnTokenBalance() public {
      vm.startPrank(Daniel);
      assertEq(deployedContract.owner(), Daniel);
      
      uint256 balanceBeforeBurn = deployedContract.balanceOf(address(deployedContract));
      deployedContract.burn(30000);

      uint256 balanceAfterBurn = deployedContract.balanceOf(address(deployedContract));
      assertEq(balanceAfterBurn, balanceBeforeBurn - 30000);
      vm.stopPrank();
   }
}
