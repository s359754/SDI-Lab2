
library IEEE;
use IEEE.std_logic_1164.all; --  libreria IEEE con definizione tipi standard logic
use IEEE.numeric_std.all;


entity fmc_datapath is
generic(
		bus_length: INTEGER:= 16
);
port( 
	-- Segnali MCU - FMC
	FMC_CLK, FMC_NE1, FMC_NOE, FMC_NWE : in STD_LOGIC;
	FMC_AD: inout STD_LOGIC_VECTOR ((bus_length-1) downto 0);
	
	-- Segnali FMC - Memoria
	A: out STD_LOGIC_VECTOR ((bus_length-1) downto 0);
	DOUT: out STD_LOGIC_VECTOR ((bus_length-1) downto 0);
	DIN: in STD_LOGIC_VECTOR ((bus_length-1) downto 0);
	RD, WR: out STD_LOGIC

);
end	fmc_datapath;

---------------------------------------------

architecture structural of fmc_datapath is
	
	
	
	component fmc_fsm is
	generic(
		bus_length: INTEGER:= 16
	);
	port (
		-- Segnali MCU - FMC
		FMC_CLK, FMC_NE1, FMC_NOE, FMC_NWE : in STD_LOGIC;
	
		-- Segnali FMC - Registri
		ADD_LE, DIN_OE, DOUT_LE : out STD_LOGIC;
	
		-- Segnali FMC - Memoria
		RD, WR: out STD_LOGIC
	);
	end component;
	
	component FD is
	port (	D:	in	STD_LOGIC_VECTOR (15 downto 0);
		E: in STD_LOGIC;
		CK:	in	STD_LOGIC;
		Q:	out	STD_LOGIC_VECTOR(15 downto 0)
	);
	end component;
	
	
	signal ff_A_out, ff_DOUT_out : STD_LOGIC_VECTOR (15 downto 0);
	signal dp_ADD_LE, dp_DIN_OE, dp_DOUT_LE : STD_LOGIC;
	
	begin
	
	A <= ff_A_out;
	DOUT <= ff_DOUT_out;
	
	pm_fsm : fmc_fsm port map (
		FMC_CLK => FMC_CLK,
		FMC_NE1 => FMC_NE1,
		FMC_NOE => FMC_NOE,
		FMC_NWE => FMC_NWE,
		
		ADD_LE => dp_ADD_LE,
		DIN_OE => dp_DIN_OE,
		DOUT_LE => dp_DOUT_LE,
		
		RD => RD,
		WR => WR
	);
	
	pm_ff_ADD : FD port map (
		D => FMC_AD,
		E => dp_ADD_LE,
		CK => FMC_CLK,
		Q => ff_A_Out
	);
	
	pm_ff_DOUT : FD port map (
		D => FMC_AD,
		E => dp_DOUT_LE,
		CK => FMC_CLK,
		Q => ff_DOUT_Out
	);
	
	p_tristate: process (DIN, dp_DIN_OE)
	begin
		if dp_DIN_OE = '1' then
			FMC_AD <= DIN;
		else
			FMC_AD <= (others => 'Z');
		end if;
	end process;
	
	
end structural;
 
