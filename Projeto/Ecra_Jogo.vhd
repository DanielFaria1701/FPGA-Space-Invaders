library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Ecra_Jogo is
port
(
	clock: in std_logic;
	out_pos: out std_logic_vector(11 downto 0);
	in_pos : in std_logic_vector (11 downto 0);
	color : out std_logic_vector(2 downto 0);
	in_state: in std_logic_vector (1 downto 0)
);
end Ecra_Jogo;

architecture behavior of Ecra_Jogo is

begin
	process (in_state)
		variable flag : STD_LOGIC :='0';
		begin
		if (falling_edge(clock) and in_state = "01") then
			case in_pos is
------------------------ SCORE: XXX -------------------------------
--- Linha 1 <= Coluna 2 até 10
---------------- Primeira Linha de Inimigos ---------------------------------------
				--Primeiro inimigo 
				when b"000011000010" => 
					out_pos <= in_pos;
					color <="111"; -- Cor do inimigo (branco)
				when b"000011000011" =>
					out_pos <= in_pos;
					color <="111"; -- Cor do inimigo (branco)					
				when b"000011000100" =>
					out_pos <= in_pos;
					color <="111"; -- Cor do inimigo (branco)
				-- Segundo Inimigo
				when b"000011000111" =>
					out_pos <= in_pos;
					color <="111";
				when b"000011001000" =>
					out_pos <= in_pos;
					color <="111";
				when b"000011001001" =>
					out_pos <= in_pos;
					color <="111";
				-- Terceiro Inimigo		 					
				when b"000011001100" =>
					out_pos <= in_pos;
					color <="111";
				when b"000011001101" =>
					out_pos <= in_pos;
					color <="111";
				when b"000011001110" =>
					out_pos <= in_pos;
					color <="111";
				-- Quarto Inimigo		 					
				when b"000011010001" =>
					out_pos <= in_pos;
					color <="111";
				when b"000011010010" =>
					out_pos <= in_pos;
					color <="111";
				when b"000011010011" =>
					out_pos <= in_pos;
					color <="111";
				-- Quinto Inimigo		 					
				when b"000011010110" =>
					out_pos <= in_pos;
					color <="111";
				when b"000011010111" =>
					out_pos <= in_pos;
					color <="111";
				when b"000011011000" =>
					out_pos <= in_pos;
					color <="111";
				-- Sexto Inimigo		 					
				when b"000011011011" =>
					out_pos <= in_pos;
					color <="111";
				when b"000011011100" =>
					out_pos <= in_pos;
					color <="111";
				when b"000011011101" =>
					out_pos <= in_pos;
					color <="111";
				-- Sétimo Inimigo		 					
				when b"000011100000" =>
					out_pos <= in_pos;
					color <="111";
				when b"000011100001" =>
					out_pos <= in_pos;
					color <="111";
				when b"000011100010" =>
					out_pos <= in_pos;
					color <="111";
				-- Oitavo Inimigo		 					
				when b"000011100101" =>
					out_pos <= in_pos;
					color <="111";
				when b"000011100110" =>
					out_pos <= in_pos;
					color <="111";
				when b"000011100111" =>
					out_pos <= in_pos;
					color <="111";
---------------- Segunda Linha de Inimigos ---------------------------------------					 					 
				--Primeiro inimigo 
				when b"000110000010" => 
					out_pos <= in_pos;
					color <="111"; -- Cor do inimigo (branco)
				when b"000110000011" =>
					out_pos <= in_pos;
					color <="111"; -- Cor do inimigo (branco)					
				when b"000110000100" =>
					out_pos <= in_pos;
					color <="111"; -- Cor do inimigo (branco)
				-- Segundo Inimigo
				when b"000110000111" =>
					out_pos <= in_pos;
					color <="111";
				when b"000110001000" =>
					out_pos <= in_pos;
					color <="111";
				when b"000110001001" =>
					out_pos <= in_pos;
					color <="111";
				-- Terceiro Inimigo		 					
				when b"000110001100" =>
					out_pos <= in_pos;
					color <="111";
				when b"000110001101" =>
					out_pos <= in_pos;
					color <="111";
				when b"000110001110" =>
					out_pos <= in_pos;
					color <="111";
				-- Quarto Inimigo		 					
				when b"000110010001" =>
					out_pos <= in_pos;
					color <="111";
				when b"000110010010" =>
					out_pos <= in_pos;
					color <="111";
				when b"000110010011" =>
					out_pos <= in_pos;
					color <="111";
				-- Quinto Inimigo		 					
				when b"000110010110" =>
					out_pos <= in_pos;
					color <="111";
				when b"000110010111" =>
					out_pos <= in_pos;
					color <="111";
				when b"000110011000" =>
					out_pos <= in_pos;
					color <="111";
				-- Sexto Inimigo		 					
				when b"000110011011" =>
					out_pos <= in_pos;
					color <="111";
				when b"000110011100" =>
					out_pos <= in_pos;
					color <="111";
				when b"000110011101" =>
					out_pos <= in_pos;
					color <="111";
				-- Sétimo Inimigo		 					
				when b"000110100000" =>
					out_pos <= in_pos;
					color <="111";
				when b"000110100001" =>
					out_pos <= in_pos;
					color <="111";
				when b"000110100010" =>
					out_pos <= in_pos;
					color <="111";
				-- Oitavo Inimigo		 					
				when b"000110100101" =>
					out_pos <= in_pos;
					color <="111";
				when b"000110100110" =>
					out_pos <= in_pos;
					color <="111";
				when b"000110100111" =>
					out_pos <= in_pos;
					color <="111"; 				

---------------- Terceira Linha de Inimigos ---------------------------------------					 					 
				--Primeiro inimigo 
				when b"001001000010" => 
					out_pos <= in_pos;
					color <="111"; -- Cor do inimigo (branco)
				when b"001001000011" =>
					out_pos <= in_pos;
					color <="111"; -- Cor do inimigo (branco)					
				when b"001001000100" =>
					out_pos <= in_pos;
					color <="111"; -- Cor do inimigo (branco)
				-- Segundo Inimigo
				when b"001001000111" =>
					out_pos <= in_pos;
					color <="111";
				when b"001001001000" =>
					out_pos <= in_pos;
					color <="111";
				when b"001001001001" =>
					out_pos <= in_pos;
					color <="111";
				-- Terceiro Inimigo		 					
				when b"001001001100" =>
					out_pos <= in_pos;
					color <="111";
				when b"001001001101" =>
					out_pos <= in_pos;
					color <="111";
				when b"001001001110" =>
					out_pos <= in_pos;
					color <="111";
				-- Quarto Inimigo		 					
				when b"001001010001" =>
					out_pos <= in_pos;
					color <="111";
				when b"001001010010" =>
					out_pos <= in_pos;
					color <="111";
				when b"001001010011" =>
					out_pos <= in_pos;
					color <="111";
				-- Quinto Inimigo		 					
				when b"001001010110" =>
					out_pos <= in_pos;
					color <="111";
				when b"001001010111" =>
					out_pos <= in_pos;
					color <="111";
				when b"001001011000" =>
					out_pos <= in_pos;
					color <="111";
				-- Sexto Inimigo		 					
				when b"001001011011" =>
					out_pos <= in_pos;
					color <="111";
				when b"001001011100" =>
					out_pos <= in_pos;
					color <="111";
				when b"001001011101" =>
					out_pos <= in_pos;
					color <="111";
				-- Sétimo Inimigo		 					
				when b"001001100000" =>
					out_pos <= in_pos;
					color <="111";
				when b"001001100001" =>
					out_pos <= in_pos;
					color <="111";
				when b"001001100010" =>
					out_pos <= in_pos;
					color <="111";
				-- Oitavo Inimigo		 					
				when b"001001100101" =>
					out_pos <= in_pos;
					color <="111";
				when b"001001100110" =>
					out_pos <= in_pos;
					color <="111";
				when b"001001100111" =>
					out_pos <= in_pos;
					color <="111";

------------------ Nave Espacial -----------------------
				when b"011010010101" => -- Disparar por aqui
					out_pos <= in_pos;
					color <="010"; 
				when b"011011010101" =>
					out_pos <= in_pos;
					color <="010"; 					
				when b"011100010101" =>
					out_pos <= in_pos;
					color <="010"; 
				when b"011011010100" =>
					out_pos <= in_pos;
					color <="010"; 					
				when b"011011010110" =>
					out_pos <= in_pos;
					color <="010"; 
				when b"011100010100" =>
					out_pos <= in_pos;
					color <="010"; 
				when b"011100010011" =>
					out_pos <= in_pos;
					color <="010"; 
				when b"011100010110" =>
					out_pos <= in_pos;
					color <="010"; 
				when b"011100010111" =>
					out_pos <= in_pos;
					color <="010"; 		
													
--------------------------------------------------------			
				when others =>
					out_pos <= in_pos;
					color <= "000";
			end case;
---------------------------------------------------------------------
			
		end if;
		end process;
end behavior;