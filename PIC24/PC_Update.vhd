----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    13:44:13 03/29/2025 
-- Design Name: 
-- Module Name:    PC_Update - Behavioral 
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

entity PC_Update is
    Port ( Z : in STD_LOGIC;
			  OV : in STD_LOGIC;
			  C : in STD_LOGIC;
			  N : in STD_LOGIC;
			  Offset : in STD_LOGIC_VECTOR (15 downto 0);
			  Branch : in STD_LOGIC;
			  BranchType : in STD_LOGIC_VECTOR(2 downto 0);
			  PC : in  STD_LOGIC_VECTOR (5 downto 0);
           New_PC : out  STD_LOGIC_VECTOR (5 downto 0));
end PC_Update;

architecture Behavioral of PC_Update is
	signal PC_new : STD_LOGIC_VECTOR (5 downto 0);
	signal depl : STD_LOGIC_VECTOR (5 downto 0);
begin
	-- PC = PC + 2 if no branch
	-- PC = PC + 2 + 2*Slit16 if branch
	PC_new <= PC + 2;
	depl <= Offset(4 downto 0) & '0';
	
	New_PC <= PC_new + depl when Branch = '1' and (BranchType = "111" or
																  (BranchType = "000" and OV = '1') or
																  (BranchType = "001" and C = '1') or
																  (BranchType = "011" and N = '1') or
																  (BranchType = "010" and Z = '1')) 
				 else PC_new;

end Behavioral;

