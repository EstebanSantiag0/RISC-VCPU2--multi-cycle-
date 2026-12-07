library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mux3a1_32bits is
	port(
		sel  : in  std_logic_vector(1 downto 0);
		d0   : in  std_logic_vector(31 downto 0);
		d1   : in  std_logic_vector(31 downto 0);
		d2   : in  std_logic_vector(31 downto 0);
		dout : out std_logic_vector(31 downto 0)
	);
end mux3a1_32bits;

architecture rtl of mux3a1_32bits is
begin
	dout <= 
		d0 when sel = "00"
		else d1 when sel = "01"
		else d2 when sel = "10"
		else (others=>'0');
end rtl;