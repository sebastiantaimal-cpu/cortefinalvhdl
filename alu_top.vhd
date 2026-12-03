library ieee;
use ieee.std_logic_1164.all;

entity alu_top is
	port
	(
		A       : in  std_logic_vector(7 downto 0); 
		B       : in  std_logic_vector(7 downto 0); 
		ALU_Sel : in  std_logic_vector(2 downto 0); 
		NZVC    : out std_logic_vector(3 downto 0); 
		HEX3    : out std_logic_vector(6 downto 0); 
		HEX2    : out std_logic_vector(6 downto 0); 
		HEX1    : out std_logic_vector(6 downto 0); 
		HEX0    : out std_logic_vector(6 downto 0)  
	);
end alu_top;

architecture arch_alu_top of alu_top is

	component alu is
		port
		(
			A       : in  std_logic_vector(7 downto 0);
			B       : in  std_logic_vector(7 downto 0);
			ALU_Sel : in  std_logic_vector(2 downto 0);
			NZVC    : out std_logic_vector(3 downto 0);
			Result  : out std_logic_vector(7 downto 0)
		);
	end component;

	component deco_hex_8bit is
		port
		(
			data_in  : in  std_logic_vector(7 downto 0);
			seg_high : out std_logic_vector(6 downto 0);
			seg_low  : out std_logic_vector(6 downto 0)
		);
	end component;

	signal alu_res_sig : std_logic_vector(7 downto 0);

begin

	U_ALU : alu
		port map (
			A       => A,
			B       => B,
			ALU_Sel => ALU_Sel,
			NZVC    => NZVC,
			Result  => alu_res_sig
		);

	U_DECO_ALU : deco_hex_8bit
		port map (
			data_in  => alu_res_sig,
			seg_high => HEX3,
			seg_low  => HEX2
		);

	U_DECO_REGB : deco_hex_8bit
		port map (
			data_in  => B,
			seg_high => HEX1,
			seg_low  => HEX0
		);

end arch_alu_top;