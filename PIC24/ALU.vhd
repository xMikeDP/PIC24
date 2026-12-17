----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    08:27:21 04/12/2025 
-- Design Name: 
-- Module Name:    ALU - Behavioral 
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

entity ALU is
    Port ( Clk : in STD_LOGIC;
			  RdData1 : in  STD_LOGIC_VECTOR (15 downto 0);
           RdData2 : in  STD_LOGIC_VECTOR (15 downto 0);
           ALUOP : in  STD_LOGIC_VECTOR (2 downto 0);
           Y : out  STD_LOGIC_VECTOR (15 downto 0);
			  lit4 : in STD_LOGIC_VECTOR (3 downto 0);
			  lit5 : in STD_LOGIC_VECTOR (4 downto 0);
			  CE_N, CE_OV, CE_Z, CE_C : in STD_LOGIC;
			  N, OV, Z, C : out STD_LOGIC );
end ALU;

architecture Behavioral of ALU is
	signal OP1: STD_LOGIC_VECTOR(16 downto 0);
	signal OP2: STD_LOGIC_VECTOR(16 downto 0);
	signal sY: STD_LOGIC_VECTOR(16 downto 0);
	signal sLSR: STD_LOGIC_VECTOR(15 downto 0);
	signal sRR: STD_LOGIC_VECTOR(15 downto 0);
	signal sExtLit5: STD_LOGIC_VECTOR(16 downto 0);
	signal sSE: STD_LOGIC_VECTOR(15 downto 0);
	signal sN, sOV, sZ, sC: STD_LOGIC;
begin
	sLSR <= x"0000" + RdData1(15 downto conv_integer(lit4));

									
	sRR(15 downto 0) <= RdData2(0) & RdData2(15 downto 1);
	
	sExtLit5 <= "000000000000" & lit5;
	
	sSE <= "11111111" & RdData2(7 downto 0) when RdData2(7) = '1' else
			 "00000000" & RdData2(7 downto 0);
	
	OP1 <= '0' & RdData1;
	OP2 <= '0' & RdData2;
	
	with ALUOP select
		sY <= OP1 + OP2 when "000",
			   OP1 + (('0' & not(RdData2)) + 1) when "001",
				OP1 and OP2 when "010",
				OP1 or OP2 when "011",
				'0' & sLSR when "100",
				'0' & sRR when "101",
				OP1 xor sExtLit5 when "110",
				'0' & sSE when "111",
				'0' & x"0000" when others;
				
	Y <= sY(15 downto 0);
	
	sN <= sY(15);
	sZ <= '1' when sY(15 downto 0) = x"0000" else '0';
	sC <= not sN when ALUOP = "111" else		-- SE
		   sY(16);
	sOV <= '1' when (RdData1(15) = RdData2(15) and sY(15) = (not RdData1(15)) and ALUOP = "000") or			-- ADD (pos + pos = neg => ovf)
						 (RdData1(15) = (not RdData2(15)) and sY(15) = RdData2(15) and ALUOP = "001")		-- SUB (pos - neg = neg => ovf)
			 else '0';
	
	N <= sN when rising_edge(Clk) and CE_N = '1';
	Z <= sZ when rising_edge(Clk) and CE_Z = '1';
	C <= sC when rising_edge(Clk) and CE_C = '1';
	OV <= sOV when rising_edge(Clk) and CE_OV = '1';
end Behavioral;

