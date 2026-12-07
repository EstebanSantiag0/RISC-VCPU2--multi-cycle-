library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity regis is
	port(
		din  : in  std_logic_vector(31 downto 0);
		rst  : in  std_logic;
		we   : in  std_logic;
		clk  : in  std_logic;
		dout : out std_logic_vector(31 downto 0)
	);
end regis;

architecture rtl of regis is
begin
	process(clk)
	begin
		if rising_edge(clk) then
			if we = '1' then
				dout <= din;
			end if;
			if rst = '1' then
				dout <= (others => '0');
			end if;
		end if;
	end process;
end rtl;