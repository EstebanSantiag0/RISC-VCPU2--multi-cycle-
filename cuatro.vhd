library ieee;
use ieee.std_logic_1164.all;

entity cuatro is
	port(
		q : out std_logic_vector(31 downto 0)
	);
end cuatro;

architecture rtl of cuatro is
begin
	q <= x"00000004";
end rtl;