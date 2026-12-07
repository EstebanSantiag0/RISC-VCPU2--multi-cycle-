library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity control_unit is
	port(
		opcode    : in  std_logic_vector(6 downto 0);
		func3     : in  std_logic_vector(2 downto 0);
		func7     : in  std_logic;
		cmp       : in  std_logic;
		clk       : in  std_logic;
		rst       : in  std_logic;

		alu_op    : out std_logic_vector(3 downto 0);
		a_mux     : out std_logic_vector(1 downto 0);
		b_mux     : out std_logic_vector(1 downto 0);
		IR_we     : out std_logic;
		memory_we : out std_logic;
		di_mux    : out std_logic_vector(1 downto 0);
		reg_we    : out std_logic;
		OldPc_we  : out std_logic;
		D_mux     : out std_logic;
		addr_mux  : out std_logic;
		Pc_we     : out std_logic;
		Pc_rst	 : out std_logic
	);
end control_unit;

architecture rtl of control_unit is
	signal estado  : natural range 0 to 6 := 0;
	signal cmp_neg : boolean := false;
	
	constant R     : std_logic_vector(6 downto 0) := "0110011";
	constant I     : std_logic_vector(6 downto 0) := "0010011";
	constant S     : std_logic_vector(6 downto 0) := "0100011";
	constant B     : std_logic_vector(6 downto 0) := "1100011";
	constant L     : std_logic_vector(6 downto 0) := "0000011";
	-- U
	constant lui   : std_logic_vector(6 downto 0) := "0110111";
	constant auipc : std_logic_vector(6 downto 0) := "0010111";
	--J
	constant jal   : std_logic_vector(6 downto 0) := "1101111";
	constant jalr  : std_logic_vector(6 downto 0) := "1100111";
begin
	cmp_neg <= func3(0) = '1';
	process(clk)
	begin
		if rising_edge(clk) then
			if estado = 0 then
				estado <= 1;
			end if;
			
			if estado = 1 then
				estado <= 2;
			end if;
			
			if estado = 2 then
				if opcode = jal or opcode = auipc then
					estado <= 6;
				else
					estado <= 3;
				end if;
			end if;
			
			if estado = 3 then
				if opcode = L or opcode = S then
					estado <= 4;
				elsif opcode = B then
					estado <= 0;
				else
					estado <= 6;
				end if;
			end if;
			
			if estado = 4 then
				if opcode = L then
					estado <= 5;
				else
					estado <= 0;
				end if;
			end if;
			
			if estado = 5 then
				estado <= 6;
			end if;
			
			if estado = 6 then
				estado <= 0;
			end if;
			
			if rst = '1' then
				estado <= 0;
			end if;
		end if;
	end process;
	
	process(estado, opcode, func3, func7, cmp, cmp_neg, rst)
	begin
		alu_op <= x"0";
		a_mux <= "00";
		b_mux <= "00";
		OldPc_we <= '0';
		IR_we <= '0';
		memory_we <= '0';
		reg_we <= '0';
		di_mux <= "00";
		Pc_we <= '0';
		D_mux <= '0';
		addr_mux <= '0';
		Pc_rst <= '0';
		if rst = '1' then
			Pc_rst <= '1';
		end if;
		case estado is
			when 0=>
				a_mux <= "10";
				b_mux <= "10";
				OldPc_we <='1';
				D_mux <= '1';
			when 1 =>
				IR_we <= '1';
				Pc_we <= '1';
				D_mux <= '1';
			when 2 =>
				a_mux <= "01";
				b_mux <= "01";
			when 3 =>
				if opcode = B and (func3 = "001" or func3 ="000") then
					alu_op <= x"F";
				elsif ((opcode = R and func7='0') or opcode = I) and func3 = "111" then
					alu_op <= x"E";
				elsif ((opcode = R and func7='0') or opcode = I) and func3 = "110" then
					alu_op <= x"C";
				elsif (opcode = R or opcode = I) and func7 = '1' and func3 = "101" then
					alu_op <= x"B";
				elsif (opcode = R or opcode = I) and func7 = '0' and func3 = "101" then
					alu_op <= x"A";
				elsif ((opcode = R and func7='0') or opcode = I) and func3 = "100" then
					alu_op <= x"8";
				elsif (((opcode = R and func7='0') or opcode = I) and func3 = "011") or (opcode = B and (func3 = "110" or func3 = "111")) then
					alu_op <= x"6";
				elsif (((opcode = R and func7='0') or opcode = I) and func3 = "010") or (opcode = B and (func3 = "100" or func3 = "101")) then
					alu_op <= x"4";
				elsif (opcode = R or opcode = I) and func7 = '0' and func3 = "001" then
					alu_op <= x"2";
				elsif opcode = R and func7 = '1' and func3 = "000" then
					alu_op <= x"1";
				end if;
				
				if opcode = lui then
					a_mux <= "11";
				end if;
				if not(opcode = B or opcode = R) then
					b_mux <= "01";
				end if;
				if opcode = B and ((cmp = '1') xor cmp_neg) then
					Pc_we <= '1';
				end if;
				D_mux <= '1';
			when 4 =>
				if opcode = S then
					memory_we <= '1';
				end if;
				addr_mux <= '1';
			when 5 =>
				addr_mux <= '1';
			when others =>
				if opcode = L then
					di_mux <= "01";
				elsif opcode = jal or opcode = jalr then
					di_mux <= "10";
				end if;
				if opcode = jal or opcode = jalr then
					Pc_we <= '1';
				end if;
				a_mux <= "01";
				b_mux <= "01";
				reg_we <= '1';
				D_mux <= '1';
			end case;
	end process;
end rtl;