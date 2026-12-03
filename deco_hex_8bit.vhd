library ieee;
use ieee.std_logic_1164.all;

entity deco_hex_8bit is
	port
	(
		data_in  : in  std_logic_vector(7 downto 0);
		seg_high : out std_logic_vector(6 downto 0); 
		seg_low  : out std_logic_vector(6 downto 0)  
	);
end deco_hex_8bit;

architecture arch_deco_hex_8bit of deco_hex_8bit is

	
	function nibble_to_7seg (nibble : std_logic_vector(3 downto 0)) return std_logic_vector is
		variable seg : std_logic_vector(6 downto 0);
	begin
		case nibble is
			when "0000" => seg := "1000000";
			when "0001" => seg := "1111001";
			when "0010" => seg := "0100100";
			when "0011" => seg := "0110000";
			when "0100" => seg := "0011001";
			when "0101" => seg := "0010010";
			when "0110" => seg := "0000010";
			when "0111" => seg := "1111000";
			when "1000" => seg := "0000000";
			when "1001" => seg := "0010000";
			when "1010" => seg := "0001000";
			when "1011" => seg := "0000011";
			when "1100" => seg := "1000110";
			when "1101" => seg := "0100001";
			when "1110" => seg := "0000110";
			when "1111" => seg := "0001110";
			when others => seg := "1111111";
		end case;
		return seg;
	end function;

begin

	seg_high <= nibble_to_7seg(data_in(7 downto 4));
	seg_low  <= nibble_to_7seg(data_in(3 downto 0));

end arch_deco_hex_8bit;