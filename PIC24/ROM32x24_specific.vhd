----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    13:55:24 03/29/2025 
-- Design Name: 
-- Module Name:    ROM32x24 - Behavioral 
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

entity ROM32x24 is
    Port ( Addr : in  STD_LOGIC_VECTOR (4 downto 0);
           Data : out  STD_LOGIC_VECTOR (23 downto 0));
end ROM32x24;

architecture Behavioral of ROM32x24 is
	type tROM is array (0 to 31) of STD_LOGIC_VECTOR(23 downto 0);
	
	constant ROM : tROM := (
								-- LOOP:
						x"808100", -- mov 0x1020, w0 ;INW0=0080
						x"FB0080", -- se w0, w1 ; w1 = ff80 (SE TEST)
						x"DE0944", -- lsr w1, #0x4, w2 ; w2 = ff80 >> 4 = 0ff8 (LSR TEST)
						x"6901FF", -- xor w2, #0x1f, w3 ; w3 = 0ff8 xor 001f = 0fe7 (XOR TEST) 
						x"D30203", -- rrnc w3, w4 ; w4 = 87f3 (RRNC TEST)
						x"500280", -- sub w0, w0, w5 ; w5 = 0 (Z = 1)
						x"320001", -- bra z, TEST_CARRY ; Z = 1 => jump to TEST_CARRY
						x"37FFF8", -- bra LOOP
								-- TEST_CARRY:
						x"808100", -- mov 0x1020, w0 ;INW0=ffff
						x"808111", -- mov 0x1022, w1 ;INW1=0001
						x"400101", -- add w0, w1, w2 ; w5 = 0000 (C = 1; Z = 1)
						x"310001", -- bra c, TEST_OVERFLOW ; C = 1 => jump to TEST_OVERFLOW
						x"37FFF3", -- bra LOOP
								-- TEST_OVERFLOW:
						x"808100", -- mov 0x1020, w0 ;INW0=7fff
						x"808111", -- mov 0x1022, w1 ;INW1=0001
						x"400101", -- add w0, w1, w2 ; w5 = 8000 (OV = 1; N = 1)
						x"300001", -- bra ov, TEST_NEGATIVE ; OV = 1 => jump to TEST_NEGATIVE
						x"37FFEE", -- bra LOOP 
								-- TEST_NEGATIVE:
						x"330001", -- bra n, CHECK ; N = 1 => jump to CHECK
						x"37FFEC", -- bra LOOP
								-- CHECK:
						x"808100", -- mov 0x1020, w0 ;INW0=1234
						x"808111", -- mov 0x1022, w1 ;INW1=4321
						x"400101", -- add w0, w1, w2 ; random operation for check
						x"37FFE8", -- bra LOOP
						
						x"000000", -- 24
						x"000000", -- 25
						x"000000", -- 26
						x"000000", -- 27
						x"000000", -- 28
						x"000000", -- 29
						x"000000", -- 30
						x"000000"  -- 31
						);
begin
	Data <= ROM(conv_integer(Addr));

end Behavioral;

