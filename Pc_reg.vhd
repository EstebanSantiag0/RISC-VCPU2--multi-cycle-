library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Pc_reg is
	port(
		din  : in  std_logic_vector(31 downto 0);
		dout : out std_logic_vector(31 downto 0);
		we 	 : in  std_logic;
		rst    : in  std_logic;
		clk    : in  std_logic
	);
end Pc_reg;

architecture rtl of Pc_reg is
begin
	u1 : entity work.regis
		port map(
			clk  => clk,
			we   => we,
			din  => din,
			rst  => rst,
			dout => dout
		);
end rtl;