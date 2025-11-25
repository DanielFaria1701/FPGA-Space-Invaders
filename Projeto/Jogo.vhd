library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Jogo is
port
(
	clock: in std_logic;
	reset: in std_logic;  
	out_pos: out std_logic_vector(11 downto 0);
	in_pos : in std_logic_vector (11 downto 0);
	pos_nav_p1, pos_nav_p2, pos_nav_p3, pos_nav_p4, pos_nav_p5, pos_nav_p6, pos_nav_p7, pos_nav_p8, pos_nav_p9, pos_tiro, pos_tiro_inimigo1, pos_tiro_inimigo2, pos_tiro_inimigo3: in std_logic_vector (11 downto 0);
	inimigo_select1, inimigo_select2, inimigo_select3: in std_logic_vector(4 downto 0);
	out_char: out std_logic_vector(5 downto 0);
	color : out std_logic_vector(2 downto 0);
	in_state: in std_logic_vector (2 downto 0);
	out_score: out std_logic_vector (4 downto 0);
	win,lose: out std_logic
);
end Jogo;


architecture behavior of Jogo is
	type inimigo_type is array (0 to 23) of std_logic; -- 24 inimigos no total
    signal inimigos: inimigo_type := (others => '1'); -- 1 indica que o inimigo está vivo
	signal tiro_ativo: std_logic := '0'; -- Indica se o tiro está ativo ou não
	signal pos_tiro_reg, pos_tiro_inimigo_reg1, pos_tiro_inimigo_reg2, pos_tiro_inimigo_reg3: std_logic_vector(11 downto 0) := (others => '0'); -- Registro para a posição do tiro
	signal aux: std_logic_vector(11 downto 0) := b"001001100111"; -- Variável auxiliar com o pixel do último inimigo
	signal score: integer range 0 to 99 := 0; -- Sinal interno para a pontuação
	signal digit1, digit2 : integer range 0 to 9;
	signal random_index1, random_index2, random_index3: integer range 0 to 23 := 0; -- Sinal interno para a pontuação
	signal nave_acertada: std_logic := '0'; -- Sinal que indica se a nave foi acertada
begin
	process (in_state)
		begin
		if reset = '1' then
			-- Reset all signals to their initial states
            inimigos <= (others => '1');
            tiro_ativo <= '0';
            pos_tiro_reg <= (others => '0');
            pos_tiro_inimigo_reg1 <= (others => '1');
            pos_tiro_inimigo_reg2 <= (others => '1');
            pos_tiro_inimigo_reg3 <= (others => '1');                                    
            score <= 0;
            win <= '0';
            lose <= '0';
            out_pos <= (others => '0');
            out_char <= (others => '0');
            color <= (others => '0');
            nave_acertada <= '0';
		elsif (falling_edge(clock) and in_state = "001") then			
			digit1 <= score / 10;  -- Dígito das dezenas
			digit2 <= score mod 10;  -- Dígito das unidades
			random_index1 <= to_integer(unsigned(inimigo_select1));
			random_index2 <= to_integer(unsigned(inimigo_select2));
			random_index3 <= to_integer(unsigned(inimigo_select3));
			case in_pos is
	------------------------ SCORE: XXX -------------------------------
	--- Linha 0 <= Coluna 2 até 10
				when b"000000000010" => --S
					out_pos <= in_pos;
					out_char <= "010011";
				when b"000000000011" => --C
					out_pos <= in_pos;
					out_char <= "000011";
				when b"000000000100" => --O
					out_pos <= in_pos;
					out_char <= "001111";
				when b"000000000101" => --R
					out_pos <= in_pos;
					out_char <= "010010";
				when b"000000000110" => --E
					out_pos <= in_pos;
					out_char <= "000101";
				when b"000000000111" => --(-)
					out_pos <= in_pos;
					out_char <= "101101";
				when b"000000001000" => --X
					out_pos <= in_pos;
					case digit1 is
						when 0 =>
							out_char <= "110000";
						when 1 =>
							out_char <= "110001";
						when 2 =>
							out_char <= "110010";
						when 3 =>
							out_char <= "110011";
						when 4 =>
							out_char <= "110100";
						when 5 =>
							out_char <= "110101";
						when 6 =>
							out_char <= "110110";
						when 7 =>
							out_char <= "110111";
						when 8 =>
							out_char <= "111000";
						when 9 =>
							out_char <= "111001";
						when others =>
							out_char <= (others => '0'); -- Valor padrão caso digit1 esteja fora do intervalo
					end case;
				when b"000000001001" => --X
					out_pos <= in_pos;
					case digit2 is
						when 0 =>
							out_char <= "110000";
						when 1 =>
							out_char <= "110001";
						when 2 =>
							out_char <= "110010";
						when 3 =>
							out_char <= "110011";
						when 4 =>
							out_char <= "110100";
						when 5 =>
							out_char <= "110101";
						when 6 =>
							out_char <= "110110";
						when 7 =>
							out_char <= "110111";
						when 8 =>
							out_char <= "111000";
						when 9 =>
							out_char <= "111001";
						when others =>
							out_char <= (others => '0'); -- Valor padrão caso digit1 esteja fora do intervalo
					end case;		
-------------------------------------------------------------------------------------------
	---------------- Primeira Linha de Inimigos ---------------------------------------
				--Primeiro inimigo 
				when b"000011000010" => 
					if inimigos(0) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(0) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0'; -- Tiro desaparece
							score <= score + 1; -- Incrementar a pontuação
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000011000011" =>
					if inimigos(0) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(0) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0'; -- Tiro desaparece
							score <= score + 1; -- Incrementar a pontuação
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000011000100" =>
					if inimigos(0) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(0) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0'; -- Tiro desaparece
							score <= score + 1; -- Incrementar a pontuação
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;

				-- Segundo Inimigo
				when b"000011000111" =>
					if inimigos(1) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(1) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000011001000" =>
					if inimigos(1) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(1) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000011001001" =>
					if inimigos(1) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(1) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;

				-- Terceiro Inimigo		 					
				when b"000011001100" =>
					if inimigos(2) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(2) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000011001101" =>
					if inimigos(2) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(2) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000011001110" =>
					if inimigos(2) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(2) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;

				-- Quarto Inimigo		 					
				when b"000011010001" =>
					if inimigos(3) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(3) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000011010010" =>
					if inimigos(3) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(3) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000011010011" =>
					if inimigos(3) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(3) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				
				-- Quinto Inimigo		 					
				when b"000011010110" =>
					if inimigos(4) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(4) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000011010111" =>
					if inimigos(4) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(4) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000011011000" =>
					if inimigos(4) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(4) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				-- Sexto Inimigo		 					
				when b"000011011011" =>
					if inimigos(5) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(5) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000011011100" =>
					if inimigos(5) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(5) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000011011101" =>
					if inimigos(5) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(5) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;

				-- Sétimo Inimigo		 					
				when b"000011100000" =>
					if inimigos(6) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(6) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000011100001" =>
					if inimigos(6) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(6) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000011100010" =>
					if inimigos(6) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(6) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
					
				-- Oitavo Inimigo		 					
				when b"000011100101" =>
					if inimigos(7) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(7) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000011100110" =>
					if inimigos(7) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(7) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000011100111" =>
					if inimigos(7) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(7) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;

-------------------------------------------------------------------------------------------
	---------------- Segunda Linha de Inimigos ---------------------------------------					 					 
				--Primeiro inimigo 
				when b"000110000010" => 
					if inimigos(8) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(8) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0'; -- Tiro desaparece
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000110000011" =>
					if inimigos(8) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(8) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0'; -- Tiro desaparece
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;					
				when b"000110000100" =>
					if inimigos(8) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(8) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0'; -- Tiro desaparece
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;

				-- Segundo Inimigo
				when b"000110000111" =>
					if inimigos(9) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(9) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000110001000" =>
					if inimigos(9) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(9) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000110001001" =>
					if inimigos(9) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(9) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
					
				-- Terceiro Inimigo		 					
				when b"000110001100" =>
					if inimigos(10) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(10) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000110001101" =>
					if inimigos(10) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(10) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000110001110" =>
					if inimigos(10) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(10) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
					
				-- Quarto Inimigo		 					
				when b"000110010001" =>
					if inimigos(11) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(11) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000110010010" =>
					if inimigos(11) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(11) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000110010011" =>
					if inimigos(11) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(11) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
					
				-- Quinto Inimigo		 					
				when b"000110010110" =>
					if inimigos(12) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(12) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000110010111" =>
					if inimigos(12) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(12) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000110011000" =>
					if inimigos(12) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(12) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
					
				-- Sexto Inimigo		 					
				when b"000110011011" =>
					if inimigos(13) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(13) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000110011100" =>
					if inimigos(13) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(13) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000110011101" =>
					if inimigos(13) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(13) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
					
				-- Sétimo Inimigo		 					
				when b"000110100000" =>
					if inimigos(14) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(14) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000110100001" =>
					if inimigos(14) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(14) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000110100010" =>
					if inimigos(14) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(14) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
					
				-- Oitavo Inimigo		 					
				when b"000110100101" =>
					if inimigos(15) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(15) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000110100110" =>
					if inimigos(15) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(15) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"000110100111" =>
					if inimigos(15) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(15) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if; 				

-------------------------------------------------------------------------------------------
	---------------- Terceira Linha de Inimigos ---------------------------------------					 					 
				--Primeiro inimigo 
				when b"001001000010" => 
					if inimigos(16) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(16) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0'; -- Tiro desaparece
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"001001000011" =>
					if inimigos(16) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(16) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0'; -- Tiro desaparece
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;					
				when b"001001000100" =>
					if inimigos(16) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(16) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0'; -- Tiro desaparece
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
					
				-- Segundo Inimigo
				when b"001001000111" =>
					if inimigos(17) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(17) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"001001001000" =>
					if inimigos(17) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(17) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"001001001001" =>
					if inimigos(17) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(17) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
					
				-- Terceiro Inimigo		 					
				when b"001001001100" =>
					if inimigos(18) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(18) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"001001001101" =>
					if inimigos(18) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(18) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"001001001110" =>
					if inimigos(18) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(18) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
					
				-- Quarto Inimigo		 					
				when b"001001010001" =>
					if inimigos(19) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(19) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"001001010010" =>
					if inimigos(19) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(19) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"001001010011" =>
					if inimigos(19) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(19) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
					
				-- Quinto Inimigo		 					
				when b"001001010110" =>
					if inimigos(20) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(20) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"001001010111" =>
					if inimigos(20) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(20) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"001001011000" =>
					if inimigos(20) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(20) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
					
				-- Sexto Inimigo		 					
				when b"001001011011" =>
					if inimigos(21) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(21) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"001001011100" =>
					if inimigos(21) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(21) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"001001011101" =>
					if inimigos(21) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(21) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
					
				-- Sétimo Inimigo		 					
				when b"001001100000" =>
					if inimigos(22) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(22) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"001001100001" =>
					if inimigos(22) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(22) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"001001100010" =>
					if inimigos(22) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(22) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
					
				-- Oitavo Inimigo		 					
				when b"001001100101" =>
					if inimigos(23) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(23) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"001001100110" =>
					if inimigos(23) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(23) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;
				when b"001001100111" =>
					if inimigos(23) = '1' then
						if in_pos = pos_tiro_reg then
							inimigos(23) <= '0'; -- Inimigo atingido
							color <= "000"; -- Inimigo desaparece
							tiro_ativo <= '0';
							score <= score + 1;
						else
							out_pos <= in_pos;
							color <="111"; -- Cor do inimigo (branco)
						end if;
					else
						color <= "000"; -- Inimigo já foi atingido
					end if;

-------------------------------------------------------------------------------------------					
	--------------------------------------------------------			
				when others =>
					out_pos <= in_pos;
					out_char <= "100000";
					color <= "000";
			end case;
	------------------ Nave Espacial -----------------------
			if in_pos = pos_nav_p1 then -- Disparar por aqui
				out_pos <= in_pos;
				color <="010"; 
			elsif in_pos = pos_nav_p2 then
				out_pos <= in_pos;
				color <="010";
			elsif in_pos = pos_nav_p3 then
				out_pos <= in_pos;
				color <="010";
			elsif in_pos = pos_nav_p4 then
				out_pos <= in_pos;
				color <="010";
			elsif in_pos = pos_nav_p5 then
				out_pos <= in_pos;
				color <="010";
			elsif in_pos = pos_nav_p6 then
				out_pos <= in_pos;
				color <="010";
			elsif in_pos = pos_nav_p7 then
				out_pos <= in_pos;
				color <="010";
			elsif in_pos = pos_nav_p8 then
				out_pos <= in_pos;
				color <="010";
			elsif in_pos = pos_nav_p9 then
				out_pos <= in_pos;
				color <="010";
			elsif in_pos = pos_tiro and tiro_ativo = '1' then
				pos_tiro_reg <= pos_tiro;
				out_pos <= in_pos;
				color <="001";
			end if;
			
			if inimigos(random_index1) = '1' then
				if in_pos = pos_tiro_inimigo1 then
					pos_tiro_inimigo_reg1 <= pos_tiro_inimigo1;
					out_pos <= in_pos;
					color <="011";
				end if;
			end if;
			if inimigos(random_index2) = '1' then
				if in_pos = pos_tiro_inimigo2 then
					pos_tiro_inimigo_reg2 <= pos_tiro_inimigo2;				
					out_pos <= in_pos;
					color <="011";
				end if;
			end if;
			if inimigos(random_index3) = '1' then
				if in_pos = pos_tiro_inimigo3 then
					pos_tiro_inimigo_reg3 <= pos_tiro_inimigo3;
					out_pos <= in_pos;
					color <="011";
				end if;
			end if;				
		
			if tiro_ativo = '0' and unsigned(pos_tiro) > unsigned(aux) then
				tiro_ativo <= '1';
            end if;	
            
            if score = 24 then
				win <= '1';
				lose <= '0';
				color <= "000";
				out_score <= std_logic_vector(to_unsigned(score, 5));
  			else
				lose <= '0';
				win <= '0';
  			end if;
  			
			if pos_tiro_inimigo_reg1 = pos_nav_p1 or pos_tiro_inimigo_reg1 = pos_nav_p2 or pos_tiro_inimigo_reg1 = pos_nav_p3 or
               pos_tiro_inimigo_reg1 = pos_nav_p4 or pos_tiro_inimigo_reg1 = pos_nav_p5 or pos_tiro_inimigo_reg1 = pos_nav_p6 or
               pos_tiro_inimigo_reg1 = pos_nav_p7 or pos_tiro_inimigo_reg1 = pos_nav_p8 or pos_tiro_inimigo_reg1 = pos_nav_p9 then
                nave_acertada <= '1';
            elsif pos_tiro_inimigo_reg2 = pos_nav_p1 or pos_tiro_inimigo_reg2 = pos_nav_p2 or pos_tiro_inimigo_reg2 = pos_nav_p3 or
                  pos_tiro_inimigo_reg2 = pos_nav_p4 or pos_tiro_inimigo_reg2 = pos_nav_p5 or pos_tiro_inimigo_reg2 = pos_nav_p6 or
                  pos_tiro_inimigo_reg2 = pos_nav_p7 or pos_tiro_inimigo_reg2 = pos_nav_p8 or pos_tiro_inimigo_reg2 = pos_nav_p9 then
                nave_acertada <= '1';
            elsif pos_tiro_inimigo_reg3 = pos_nav_p1 or pos_tiro_inimigo_reg3 = pos_nav_p2 or pos_tiro_inimigo_reg3 = pos_nav_p3 or
                  pos_tiro_inimigo_reg3 = pos_nav_p4 or pos_tiro_inimigo_reg3 = pos_nav_p5 or pos_tiro_inimigo_reg3 = pos_nav_p6 or
                  pos_tiro_inimigo_reg3 = pos_nav_p7 or pos_tiro_inimigo_reg3 = pos_nav_p8 or pos_tiro_inimigo_reg3 = pos_nav_p9 then
                nave_acertada <= '1';
            else
                nave_acertada <= '0';
            end if;
            
            if nave_acertada = '1' then
                lose <= '1';
                win <= '0';
                color <= "000";
                out_score <= std_logic_vector(to_unsigned(score, 5));
			else 
				lose <= '0';
			end if;

            		
		end if;
---------------------------------------------------------------------
    end process;
end behavior;