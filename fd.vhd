library IEEE;
use IEEE.std_logic_1164.all; 

entity FD is
	port (	D:	in	STD_LOGIC_VECTOR (15 downto 0);
		E: in STD_LOGIC;
		CK:	in	STD_LOGIC;
		Q:	out	STD_LOGIC_VECTOR(15 downto 0));
end FD;


architecture behavioral of FD is -- flip flop D

begin
	PSYNCH: process(CK)
	begin
		if CK'event and CK='1' then -- positive edge triggered:
			if (E = '1') then
				Q <= D; -- copia l'ingresso sull'uscita
			end if;
		end if;
	end process;

end behavioral;



