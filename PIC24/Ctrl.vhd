----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    18:32:16 12/25/2025 
-- Design Name: 
-- Module Name:    Ctrl - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

---- Uncomment the following library declaration if instantiating
---- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Ctrl is
    Port ( OP : in  STD_LOGIC_VECTOR (4 downto 0);
           ALUOP : out  STD_LOGIC_VECTOR (2 downto 0);
           MemWr : out  STD_LOGIC;
           Mem2Reg : out  STD_LOGIC;
           RegWr : out  STD_LOGIC;
           RegDest : out  STD_LOGIC;
			  RegTarget : out STD_LOGIC;
           Branch : out  STD_LOGIC;
			  CE_N : out  STD_LOGIC;
			  CE_OV : out  STD_LOGIC;
			  CE_Z : out  STD_LOGIC;
			  CE_C : out  STD_LOGIC);
end Ctrl;

architecture Behavioral of Ctrl is

begin	
	MemWr <= '1' when OP = "10001" else '0';	-- MOV Wns, f
	
	Mem2Reg <= '1' when OP = "10000" else '0';	-- MOV f, Wns
	
	RegWr <= '0' when 
				OP = "10001" or 	-- MOV Wns, f
				OP = "00110" 		-- all branches
				else '1';
				
	RegDest <= '0' when 
					OP = "10000" or 	-- MOV f, Wnd
					OP = "10001" or 	-- MOV Wns, f
					OP = "00110" 		-- all branches
					else '1';
					
	RegTarget <= '1' when OP = "11011" else '0';	-- LSR Wb, #lit4, Wnd
					
	Branch <= '1' when OP = "00110" else '0';	-- all branches
	
	CE_N <= '1' when
			  OP = "01000" or		-- ADD
			  OP = "01010" or		-- SUB
			  OP = "01100" or		-- AND
			  OP = "01110" or		-- IOR
			  OP = "11011" or		-- LSR Wb, #lit4, Wnd
			  OP = "11010" or		-- RRNC Ws, Wd
			  OP = "01101" or    -- XOR Wb, #lit5, Wd
			  OP = "11111"			-- SE Ws, Wd
			  else '0';

	CE_OV <= '1' when
				OP = "01000" or	-- ADD
				OP = "01010"		-- SUB
				else '0';
				
	CE_Z <= '1' when
			  OP = "01000" or		-- ADD
			  OP = "01010" or		-- SUB
			  OP = "01100" or		-- AND
			  OP = "01110" or		-- IOR
			  OP = "11011" or		-- LSR Wb, #lit4, Wnd
			  OP = "11010" or		-- RRNC Ws, Wd
			  OP = "01101" or    -- XOR Wb, #lit5, Wd
			  OP = "11111"			-- SE Ws, Wd
			  else '0';

	CE_C <= '1' when
			  OP = "01000" or		-- ADD
			  OP = "01010" or		-- SUB
			  OP = "11111"			-- SE Ws, Wd
			  else '0';
			  
	ALUOP <= "000" when OP = "01000" else		-- ADD
				"001" when OP = "01010" else		-- SUB
				"010" when OP = "01100" else		-- AND
				"011" when OP = "01110" else		-- IOR
				"100" when OP = "11011" else		-- LSR Wb, #lit4, Wnd
				"101" when OP = "11010" else     -- RRNC Ws, Wd
				"110" when OP = "01101" else     -- XOR Wb, #lit5, Wd
				"111" when OP = "11111";         -- SE Ws, Wd
end Behavioral;

