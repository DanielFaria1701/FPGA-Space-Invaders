library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity HighScores is
port
(
	clock, reset: in std_logic;
	out_pos: out std_logic_vector(11 downto 0);
	out_char: out std_logic_vector(5 downto 0);
	in_pos : in std_logic_vector (11 downto 0);
    score0, score1, score2, score3, score4, score5, score6, score7, score8 : in std_logic_vector(4 downto 0);       
	in_state: in std_logic_vector (2 downto 0)
);
end HighScores;

architecture behavior of HighScores is
    type ScoreArray is array (0 to 8) of integer range 0 to 99;
    type DigitArray is array (0 to 8) of integer range 0 to 9;
	signal scores: ScoreArray := (others => 0); -- Array para os 9 scores mais altos
    signal digit1_array, digit2_array: DigitArray; -- Arrays para dígitos das dezenas e unidades
begin
	process(in_state)
	variable temp_score: integer;
	begin
		if reset = '1' then
			out_pos <= (others => '0');
            out_char <= (others => '0');
		elsif (falling_edge(clock) and in_state = "100") then
			scores(0) <= to_integer(unsigned(score0));
			scores(1) <= to_integer(unsigned(score1));
			scores(2) <= to_integer(unsigned(score2));
			scores(3) <= to_integer(unsigned(score3));
			scores(4) <= to_integer(unsigned(score4));
			scores(5) <= to_integer(unsigned(score5));
			scores(6) <= to_integer(unsigned(score6));
			scores(7) <= to_integer(unsigned(score7));
			scores(8) <= to_integer(unsigned(score8));

			for i in 0 to 8 loop
				temp_score := scores(i);
				digit1_array(i) <= temp_score / 10;  -- Dígito das dezenas
				digit2_array(i) <= temp_score mod 10;  -- Dígito das unidades
			end loop;	
			case in_pos is
				when b"000101001110" => --H
					out_pos <= in_pos;
					out_char <= "001000";
				when b"000101001111" => --I
					out_pos <= in_pos;
					out_char <= "001001";
				when b"000101010000" => --G
					out_pos <= in_pos;
					out_char <= "000111";
				when b"000101010001" => --H
					out_pos <= in_pos;
					out_char <= "001000"; 
				when b"000101010010" => --S
					out_pos <= in_pos;
					out_char <= "010011";
				when b"000101010011" => --C
					out_pos <= in_pos;
					out_char <= "000011";
				when b"000101010100" => --O
					out_pos <= in_pos;
					out_char <= "001111";
				when b"000101010101" => --R
					out_pos <= in_pos;
					out_char <= "010010";
				when b"000101010110" => --E
					out_pos <= in_pos;
					out_char <= "000101";
				when b"000101010111" => --S
					out_pos <= in_pos;
					out_char <= "010011";						

--------------------------------------------------------
				when b"000110001110" => --1
					out_pos <= in_pos;
					out_char <= "110001";
				when b"000110001111" => --(-)
					out_pos <= in_pos;
					out_char <= "101101";
				when b"000110010000" => --X
					out_pos <= in_pos;
					case digit1_array(0) is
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
				when b"000110010001" => --X
					out_pos <= in_pos;
					case digit2_array(0) is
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
--------------------------------------------------------
				when b"000111001110" => --2
					out_pos <= in_pos;
					out_char <= "110010";
				when b"000111001111" => --(-)
					out_pos <= in_pos;
					out_char <= "101101";
				when b"000111010000" => --X
					out_pos <= in_pos;
					case digit1_array(1) is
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
				when b"000111010001" => --X
					out_pos <= in_pos;
					case digit2_array(1) is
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
--------------------------------------------------------
				when b"001000001110" => --3
					out_pos <= in_pos;
					out_char <= "110011";
				when b"001000001111" => --(-)
					out_pos <= in_pos;
					out_char <= "101101";
				when b"001000010000" => --X
					out_pos <= in_pos;
					case digit1_array(2) is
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
				when b"001000010001" => --X
					out_pos <= in_pos;
					case digit2_array(2) is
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
--------------------------------------------------------
				when b"001001001110" => --4
					out_pos <= in_pos;
					out_char <= "110100";
				when b"001001001111" => --(-)
					out_pos <= in_pos;
					out_char <= "101101";
				when b"001001010000" => --X
					out_pos <= in_pos;
					case digit1_array(3) is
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
				when b"001001010001" => --X
					out_pos <= in_pos;
					case digit2_array(3) is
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
--------------------------------------------------------
				when b"001010001110" => --5
					out_pos <= in_pos;
					out_char <= "110101";
				when b"001010101110" => --(-)
					out_pos <= in_pos;
					out_char <= "101101";
				when b"001010010000" => --X
					out_pos <= in_pos;
					case digit1_array(4) is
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
				when b"001010010001" => --X
					out_pos <= in_pos;
					case digit2_array(4) is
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
--------------------------------------------------------
				when b"001011001110" => --6
					out_pos <= in_pos;
					out_char <= "110110";
				when b"001011001111" => --(-)
					out_pos <= in_pos;
					out_char <= "101101";
				when b"001011010000" => --X
					out_pos <= in_pos;
					case digit1_array(5) is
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
				when b"001011010001" => --X
					out_pos <= in_pos;
					case digit2_array(5) is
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
--------------------------------------------------------
				when b"001100001110" => --7
					out_pos <= in_pos;
					out_char <= "110111";
				when b"001100001111" => --(-)
					out_pos <= in_pos;
					out_char <= "101101";
				when b"001100010000" => --X
					out_pos <= in_pos;
					case digit1_array(6) is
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
				when b"001100010001" => --X
					out_pos <= in_pos;
					case digit2_array(6) is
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
--------------------------------------------------------
				when b"001101001110" => --8
					out_pos <= in_pos;
					out_char <= "111000";
				when b"001101001111" => --(-)
					out_pos <= in_pos;
					out_char <= "101101";
				when b"001101010000" => --X
					out_pos <= in_pos;
					case digit1_array(7) is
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
				when b"001101010001" => --X
					out_pos <= in_pos;
					case digit2_array(7) is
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
--------------------------------------------------------
				when b"001110001110" => --9
					out_pos <= in_pos;
					out_char <= "111001";
				when b"001110001111" => --(-)
					out_pos <= in_pos;
					out_char <= "101101";
				when b"001110010000" => --X
					out_pos <= in_pos;
					case digit1_array(8) is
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
				when b"001110010001" => --X
					out_pos <= in_pos;
					case digit2_array(8) is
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
																	
--------------------------------------------------------
				
				when b"011011001011" => --(-)
					out_pos <= in_pos;
					out_char <= "101101";				
				when b"011011001100" => --P
					out_pos <= in_pos;
					out_char <= "010000";
				when b"011011001101" => --R
					out_pos <= in_pos;
					out_char <= "010010";
				when b"011011001110" => --E 
					out_pos <= in_pos;
					out_char <= "000101";
				when b"011011001111" => --S
					out_pos <= in_pos;
					out_char <= "010011";
				when b"011011010000" => --S
					out_pos <= in_pos;
					out_char <= "010011";
					
				when b"011011010010" => --E
					out_pos <= in_pos;
					out_char <= "000101";
				when b"011011010011" => --N
					out_pos <= in_pos;
					out_char <= "001110";
				when b"011011010100" => --T
					out_pos <= in_pos;
					out_char <= "010100";	
				when b"011011010101" => --E
					out_pos <= in_pos;
					out_char <= "000101";
				when b"011011010110" => --R
					out_pos <= in_pos;
					out_char <= "010010";
					
				when b"011011011000" => --T
					out_pos <= in_pos;
					out_char <= "010100";
				when b"011011011001" => --O
					out_pos <= in_pos;
					out_char <= "001111";
				
				when b"011011011011" => --B
					out_pos <= in_pos;
					out_char <= "000010";
				when b"011011011100" => --A
					out_pos <= in_pos;
					out_char <= "000001";
				when b"011011011101" => --C
					out_pos <= in_pos;
					out_char <= "000011";
				when b"011011011110" => --K
					out_pos <= in_pos;
					out_char <= "001011";													
--------------------------------------------------------			
				
				when others =>
					out_pos <= in_pos;
					out_char <="100000";
			end case;
---------------------------------------------------------------------
			
		end if;
	end process;
end behavior;