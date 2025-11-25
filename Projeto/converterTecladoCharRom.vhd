library ieee;
use 	ieee.std_logic_1164.all;
use 	ieee.std_logic_unsigned.all;
use 	ieee.numeric_std.all;

entity converterTecladoCharRom is
	port (
		clock: in std_logic;
		inputTeclado: in std_logic_vector(7 downto 0);
		tecla_d, tecla_a, tecla_w, tecla_1, tecla_2, enter: out std_logic
 	) ;
end converterTecladoCharRom;
architecture behavior of converterTecladoCharRom is
		signal charFromKeyboard : std_logic_vector(7 downto 0);
begin
	process (clock)
	begin
	if rising_edge(clock) then
		charFromKeyboard <= inputTeclado;		
		--if D then put D output = 1
		if charFromKeyboard = b"00100011" then 
			tecla_d <= '1';
			else
			tecla_d <= '0';
		end if;
		
		--if A then put A output = 1
		if charFromKeyboard = b"00011100" then
			tecla_a <= '1';
			else
			tecla_a <= '0';
		end if;
		
		--if W then put W output = 1
		if charFromKeyboard = b"00011101" then
			tecla_w <= '1';
			else
			tecla_w <= '0';
		end if;
		
		--if 1 then put 1 output = 1 
		if charFromKeyboard = b"00010110" then
			tecla_1 <= '1';
			else
			tecla_1 <= '0';
		end if;
		
		--if 2 then put 2 output = 1 
		if charFromKeyboard = b"00011110" then
			tecla_2 <= '1';
			else
			tecla_2 <= '0';
		end if;

		--if enter then put enter output = 1 
		if charFromKeyboard = b"01011010" then
			enter <= '1';
			else
			enter <= '0';
		end if;		
	
	
	end if;
	end process;
end behavior;
				