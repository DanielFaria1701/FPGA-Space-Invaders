library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity menu_inicial is
port
(
	clock: in std_logic;
	out_pos: out std_logic_vector(11 downto 0);
	out_char: out std_logic_vector(5 downto 0);
	in_pos : in std_logic_vector (11 downto 0);
	in_state: in std_logic_vector (2 downto 0)
);
end menu_inicial;

architecture behavior of menu_inicial is
begin
	process(in_state)
	begin
		if (falling_edge(clock) and in_state = "000") then
			case in_pos is
				when b"000100001110" => --S
					out_pos <= in_pos;
					out_char <= "010011";
				when b"000100001111" => --P
					out_pos <= in_pos;
					out_char <= "010000";
				when b"000100010000" => --A
					out_pos <= in_pos;
					out_char <= "000001";
				when b"000100010001" => --C
					out_pos <= in_pos;
					out_char <= "000011"; 
				when b"000100010010" => --E
					out_pos <= in_pos;
					out_char <= "000101";
				
				when b"000100010100" => --I
					out_pos <= in_pos;
					out_char <= "001001";
				when b"000100010101" => --N
					out_pos <= in_pos;
					out_char <= "001110";
				when b"000100010110" => --V
					out_pos <= in_pos;
					out_char <= "010110";
				when b"000100010111" => --A
					out_pos <= in_pos;
					out_char <= "000001";
				when b"000100011000" => --D
					out_pos <= in_pos;
					out_char <= "000100";
				when b"000100011001" => --E
					out_pos <= in_pos;
					out_char <= "000101";
				when b"000100011010" => --R
					out_pos <= in_pos;
					out_char <= "010010";
				when b"000100011011" => --S
					out_pos <= in_pos;
					out_char <= "010011";												
--------------------------------------------------------
				when b"001001010001" => --(-)
					out_pos <= in_pos;
					out_char <= "101101";				
				when b"001001010010" => --P
					out_pos <= in_pos;
					out_char <= "010000";
				when b"001001010011" => --L 
					out_pos <= in_pos;
					out_char <= "001100";
				when b"001001010100" => --A 
					out_pos <= in_pos;
					out_char <= "000001";
				when b"001001010101" => --Y
					out_pos <= in_pos;
					out_char <= "011001";
				when b"001001010110" => --[
					out_pos <= in_pos;
					out_char <= "011011";
				when b"001001010111" => --1
					out_pos <= in_pos;
					out_char <= "110001";
				when b"001001011000" => --]
					out_pos <= in_pos;
					out_char <= "011101";	
				
--------------------------------------------------------
				when b"001100001110" => --(-)
					out_pos <= in_pos;
					out_char <= "101101";
				when b"001100001111" => --H
					out_pos <= in_pos;
					out_char <= "001000";
				when b"001100010000" => --I
					out_pos <= in_pos;
					out_char <= "001001";
				when b"001100010001" => --G
					out_pos <= in_pos;
					out_char <= "000111";
				when b"001100010010" => --H
					out_pos <= in_pos;
					out_char <= "001000";
				when b"001100010011" => --S
					out_pos <= in_pos;
					out_char <= "010011";
				when b"001100010100" => --C
					out_pos <= in_pos;
					out_char <= "000011";
				when b"001100010101" => --O
					out_pos <= in_pos;
					out_char <= "001111";
				when b"001100010110" => --R
					out_pos <= in_pos;
					out_char <= "010010";
				when b"001100010111" => --E
					out_pos <= in_pos;
					out_char <= "000101";
				when b"001100011000" => --S
					out_pos <= in_pos;
					out_char <= "010011";
				when b"001100011001" => --[
					out_pos <= in_pos;
					out_char <= "011011";
				when b"001100011010" => --2
					out_pos <= in_pos;
					out_char <= "110010";
				when b"001100011011" => --]
					out_pos <= in_pos;
					out_char <= "011101";	
----------------------------------------------------------------

				when b"010101010001" => --P
					out_pos <= in_pos;
					out_char <= "010000";
				when b"010101010010" => --S
					out_pos <= in_pos;
					out_char <= "010011";
				when b"010101010011" => --D
					out_pos <= in_pos;
					out_char <= "000100";


				when b"010101010101" => --2
					out_pos <= in_pos;
					out_char <= "110010";
				when b"010101010110" => --0
					out_pos <= in_pos;
					out_char <= "110000";
				when b"010101010111" => --2
					out_pos <= in_pos;
					out_char <= "110010";
				when b"010101011000" => --4
					out_pos <= in_pos;
					out_char <= "110100";
---------------------------------------------------------------------------------------------
				
				when b"011001001111" => --D
					out_pos <= in_pos;
					out_char <= "000100";
				when b"011001010000" => --A
					out_pos <= in_pos;
					out_char <= "000001";
				when b"011001010001" => --N 
					out_pos <= in_pos;
					out_char <= "001110";
				when b"011001010010" => --I
					out_pos <= in_pos;
					out_char <= "001001";
				when b"011001010011" => --E
					out_pos <= in_pos;
					out_char <= "000101";
				when b"011001010100" => --L
					out_pos <= in_pos;
					out_char <= "001100";
					
				when b"011001010110" => --F
					out_pos <= in_pos;
					out_char <= "000110";	
				when b"011001010111" => --A 
					out_pos <= in_pos;
					out_char <= "000001";
				when b"011001011000" => --R
					out_pos <= in_pos;
					out_char <= "010010";
				when b"011001011001" => --I
					out_pos <= in_pos;
					out_char <= "001001";
				when b"011001011010" => --A
					out_pos <= in_pos;
					out_char <= "000001";					
---------------------------------------------------------------------------------------------
				
				when b"011100010000" => --R
					out_pos <= in_pos;
					out_char <= "010010";
				when b"011100010001" => --U
				    out_pos <= in_pos;
					out_char <= "010101";
				when b"011100010010" => --I
					out_pos <= in_pos;
					out_char <= "001001";
					
				when b"011100010101" => --G
					out_pos <= in_pos;
					out_char <= "000111";
				when b"011100010110" => --O
					out_pos <= in_pos;
					out_char <= "001111";
				when b"011100010111" => --M
					out_pos <= in_pos;
					out_char <= "001101";
				when b"011100011000" => --E 
					out_pos <= in_pos;
					out_char <= "000101";				
				when b"011100011001" => --S
					out_pos <= in_pos;
					out_char <= "010011";
--------------------------------------------------------			
				
				when others =>
					out_pos <= in_pos;
					out_char <="100000";
			end case;
---------------------------------------------------------------------
			
		end if;
	end process;
end behavior;