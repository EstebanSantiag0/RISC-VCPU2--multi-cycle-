library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity alu is
	port(
		srcA   : in  std_logic_vector(31 downto 0);
		srcB   : in  std_logic_vector(31 downto 0);
		alu_op : in  std_logic_vector(3 downto 0);
		res    : out std_logic_vector(31 downto 0);
		cmp    : out std_logic
	);
end alu;

architecture rtl of alu is
	signal sh: natural range 0 to 31;
	signal c : boolean;
begin
	sh <= to_integer(unsigned(srcB(4 downto 0)));
	c <= signed(srcA)<signed(srcB) when alu_op="0100"
	else unsigned(srcA)<unsigned(srcB) when alu_op="0110"
	else srcA=srcB when alu_op="1111"
	else false;
	
	res <= std_logic_vector(signed(srcA) + signed(srcB)) when alu_op="0000"
	else std_logic_vector(signed(srcA) - signed(srcB)) when alu_op="0001"
	else std_logic_vector(shift_left(unsigned(srcA), sh)) when alu_op="0010"
	else x"00000001" when c
	else srcA xor srcB when alu_op="1000"
	else std_logic_vector(shift_right(unsigned(srcA), sh)) when alu_op="1010"
	else std_logic_vector(shift_right(signed(srcA), sh)) when alu_op="1011"
	else srcA or srcB when alu_op="1100"
	else srcA and srcB when alu_op="1110"
	else (others=>'0');
	
	cmp <= '1' when c else '0';
end rtl;