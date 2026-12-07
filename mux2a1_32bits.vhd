library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mux2a1_32bits is
	port (
		sel : in  std_logic;
		d0  : in  std_logic_vector(31 downto 0);
		d1  : in  std_logic_vector(31 downto 0);
		y   : out std_logic_vector(31 downto 0)
	);
end mux2a1_32bits;

architecture rtl of mux2a1_32bits is
begin
	y <= d0 when sel  = '0' else d1;
end rtl;