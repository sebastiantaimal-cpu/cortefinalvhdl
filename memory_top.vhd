library ieee;
use ieee.std_logic_1164.all;

entity memory_top is
	port
	(
		address     : in  std_logic_vector(7 downto 0);
		data_in     : in  std_logic_vector(7 downto 0);
		writn       : in  std_logic;
		clock       : in  std_logic;
		reset       : in  std_logic;
		port_in_00  : in  std_logic_vector(7 downto 0);
		port_in_01  : in  std_logic_vector(7 downto 0);
		port_out_00 : out std_logic_vector(7 downto 0);
		port_out_01 : out std_logic_vector(7 downto 0);
		leds_dip    : out std_logic_vector(7 downto 0);
		HEX3        : out std_logic_vector(6 downto 0);
		HEX2        : out std_logic_vector(6 downto 0);
		HEX1        : out std_logic_vector(6 downto 0);
		HEX0        : out std_logic_vector(6 downto 0)
	);
end memory_top;

architecture arch_memory_top of memory_top is

	component memory is
		port
		(
			address     : in  std_logic_vector(7 downto 0);
			data_in     : in  std_logic_vector(7 downto 0);
			writn       : in  std_logic;
			clock       : in  std_logic;
			reset       : in  std_logic;
			port_in_00  : in  std_logic_vector(7 downto 0);
			port_in_01  : in  std_logic_vector(7 downto 0);
			port_out_00 : out std_logic_vector(7 downto 0);
			port_out_01 : out std_logic_vector(7 downto 0);
			data_out    : out std_logic_vector(7 downto 0)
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

	signal mem_data_out : std_logic_vector(7 downto 0);

begin

	-- Muestra la entrada del dipswitch en los LEDs de la FPGA
	leds_dip <= data_in;

	U_MEM : memory
		port map (
			address     => address,
			data_in     => data_in,
			writn       => writn,
			clock       => clock,
			reset       => reset,
			port_in_00  => port_in_00,
			port_in_01  => port_in_01,
			port_out_00 => port_out_00,
			port_out_01 => port_out_01,
			data_out    => mem_data_out
		);

	-- data_out solo va a los displays de 7 segmentos HEX3 y HEX2
	U_DECO_DATA : deco_hex_8bit
		port map (
			data_in  => mem_data_out,
			seg_high => HEX3,
			seg_low  => HEX2
		);

	U_DECO_ADDR : deco_hex_8bit
		port map (
			data_in  => address,
			seg_high => HEX1,
			seg_low  => HEX0
		);

end arch_memory_top;