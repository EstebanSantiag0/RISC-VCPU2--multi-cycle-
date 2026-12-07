library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity OldPc_reg is
	port(
		din  : in  std_logic_vector(31 downto 0);
		dout : out std_logic_vector(31 downto 0);
		we 	 : in std_logic;
		clk    : in std_logic
	);
end OldPc_reg;

architecture rtl of OldPc_reg is
	signal cable : std_logic_vector(31 downto 0);
begin
	u1 : entity work.regis
		port map(
			clk  => clk,
			we   => we,
			din  => din,
			rst  => '0',
			dout => cable
		);
		dout <= cable;
end rtl;