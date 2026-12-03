library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity alu is
	port
	(
		A       : in  std_logic_vector(7 downto 0);
		B       : in  std_logic_vector(7 downto 0);
		ALU_Sel : in  std_logic_vector(2 downto 0);
		NZVC    : out std_logic_vector(3 downto 0);
		Result  : out std_logic_vector(7 downto 0)
	);
end alu;

architecture arch_alu of alu is
begin

	ALU_PROCESS : process (A, B, ALU_Sel)
		variable Sum_uns  : unsigned(8 downto 0);
		variable Diff_uns : unsigned(8 downto 0);
		variable res_u    : unsigned(7 downto 0);
	begin
		if (ALU_Sel = "000") then 
			Sum_uns := unsigned('0' & A) + unsigned('0' & B);
			Result  <= std_logic_vector(Sum_uns(7 downto 0));

			
			NZVC(3) <= Sum_uns(7);

			
			if (Sum_uns(7 downto 0) = x"00") then
				NZVC(2) <= '1';
			else
				NZVC(2) <= '0';
			end if;

			
			if ((A(7) = '0' and B(7) = '0' and Sum_uns(7) = '1') or
				(A(7) = '1' and B(7) = '1' and Sum_uns(7) = '0')) then
				NZVC(1) <= '1';
			else
				NZVC(1) <= '0';
			end if;

			
			NZVC(0) <= Sum_uns(8);

		elsif (ALU_Sel = "001") then
			if (unsigned(A) >= unsigned(B)) then
				res_u    := unsigned(A) - unsigned(B);
				NZVC(0)  <= '0'; 
			else
				res_u    := unsigned(B) - unsigned(A);
				NZVC(0)  <= '1'; 
			end if;

			Result <= std_logic_vector(res_u);

			
			NZVC(3) <= '0';
			NZVC(1) <= '0';

			
			if (res_u = x"00") then
				NZVC(2) <= '1';
			else
				NZVC(2) <= '0';
			end if;

		else
			Result <= x"00";
			NZVC   <= "0000";
		end if;
	end process;

end arch_alu;