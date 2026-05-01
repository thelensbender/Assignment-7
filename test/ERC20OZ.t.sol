// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Test} from "../lib/forge-std/src/Test.sol"; 
import {console} from "../lib/forge-std/src/console.sol";

import "../src/ERC20OZ.sol"; // Import the contract to be tested

contract TestERC20OZ is Test {
   // Creating actor
   address Daniel = makeAddr("Daniel");

   ERC20OZ public deployedContract;
   function setUp() public {
      address owner = Daniel;
      vm.prank(owner);
      deployedContract = new ERC20OZ("thelensbender", "TLB");
   }

   // This function validates the name of the token
   function testTokenName() public view{
      assertEq(deployedContract.s_name(), "thelensbender");
      console.log("Token name is correct!");
   }

   // This function validates the symbol of the token
   function testTokenSymbol() public view{
      assertEq(deployedContract.s_symbol(), "TLB");
      console.log("Token symbol is correct!");
   }

   // This function validates the minted token
   function testMintedTokens() public view{
      assertEq(deployedContract.balanceOf(address(deployedContract)), 10000000000);
      console.log("Minted token balance is correct!");
   }

   // This function validates the owner of the contract
   function testOwner() public view{
      assertEq(deployedContract.owner(), Daniel);
      console.log("Daniel is the owner of this contract!");
   }

   // This function mints token to the owner ONLY
   function testMintToOwner() public {
      vm.prank(Daniel);
      deployedContract.mint(100000000, Daniel);
   }

   // This function mints token to the owner ONLY
   function testBurnToken() public {
      vm.prank(Daniel);
      deployedContract.burn(10000);
   }
}
