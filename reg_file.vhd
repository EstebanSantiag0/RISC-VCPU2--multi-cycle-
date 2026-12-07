library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity reg_file is
	port(
		clk : in  std_logic;
		we  : in  std_logic;
		a0  : in  std_logic_vector(4 downto 0);
		a1  : in  std_logic_vector(4 downto 0);
		ad  : in  std_logic_vector(4 downto 0);
		di  : in  std_logic_vector(31 downto 0);
		do0 : out std_logic_vector(31 downto 0);
		do1 : out std_logic_vector(31 downto 0)
	);
end reg_file;

architecture rtl of reg_file is
	type reg_array is array(0 to 31) of std_logic_vector(31 downto 0);
	
	signal regs : reg_array := (others => (others => '0'));
begin
	process(clk)
	begin
		if rising_edge(clk) then
			if we = '1' and ad /= "00000" then
				regs(to_integer(unsigned(ad))) <= di;
			end if;
		end if;
	end process;
	
	do0 <= regs(to_integer(unsigned(a0)));
	do1 <= regs(to_integer(unsigned(a1)));
end rtl;