library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity MDR_reg is
	port(
		din  : in  std_logic_vector(31 downto 0);
		dout : out std_logic_vector(31 downto 0);
		clk    : in std_logic
	);
end MDR_reg;

architecture rtl of MDR_reg is
begin
	u1 : entity work.regis
		port map(
			clk  => clk,
			we   => '1',
			din  => din,
			rst  => '0',
			dout => dout
		);
end rtl;