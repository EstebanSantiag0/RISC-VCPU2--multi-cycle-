library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity immgen is
	port(
		inst    : in  std_logic_vector(31 downto 0);
		imm     : out std_logic_vector(31 downto 0)
	);
end immgen;

architecture rtl of immgen is
	signal imm_sel : integer range 0 to 5;
begin
	imm_sel <= 0 when inst(6 downto 0) = "0000011" or inst(6 downto 0) = "0010011" or inst(6 downto 0) = "1100111"
	else 1 when inst(6 downto 0) = "0100011"
	else 2 when inst(6 downto 0) = "1100011"
	else 3 when inst(6 downto 0) = "0110111" or inst(6 downto 0) = "0010111"
	else 4 when inst(6 downto 0) = "1101111"
	else 5;
	
	imm(31) <= inst(31);
	imm(30 downto 20) <= inst(30 downto 20) when imm_sel = 3 else (others => inst(31));
	imm(19 downto 12) <= inst(19 downto 12) when imm_sel = 3 or imm_sel = 4 else (others => inst(31));
	imm(11) <= inst(20) when imm_sel = 4 else '0' when imm_sel = 3 else inst(7) when imm_sel = 2 else inst(31);
	imm(10 downto 5) <= (others => '0') when imm_sel = 3 else inst(30 downto 25);
	imm(4 downto 1) <= inst(24 downto 21) when imm_sel = 4 or imm_sel = 0 else (others => '0') when imm_sel = 3 else inst(11 downto 8);
	imm(0) <= inst(20) when imm_sel = 0 else inst(7) when imm_sel = 1 else '0';
end rtl;