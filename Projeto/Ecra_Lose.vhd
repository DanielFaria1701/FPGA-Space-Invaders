library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Ecra_Lose is
port
(
	clock,reset: in std_logic;
	out_pos: out std_logic_vector(11 downto 0);
	out_char: out std_logic_vector(5 downto 0);
	in_pos : in std_logic_vector (11 downto 0);
	in_score: in std_logic_vector (4 downto 0);
	in_state: in std_logic_vector (2 downto 0)
);
end Ecra_Lose;

architecture behavior of Ecra_Lose is
	signal score: integer range 0 to 99 := 0; -- Sinal interno para a pontuação
	signal digit1, digit2 : integer range 0 to 9;
begin
	process(in_state)
	begin
		if reset = '1' then
			out_pos <= (others => '0');
            out_char <= (others => '0');
		elsif (falling_edge(clock) and in_state = "011") then
			score <= to_integer(unsigned(in_score));
			digit1 <= score / 10;  -- Dígito das dezenas
			digit2 <= score mod 10;  -- Dígito das unidades
			
			case in_pos is
				when b"001100010001" => --Y
					out_pos <= in_pos;
					out_char <= "011001";
				when b"001100010010" => --O
					out_pos <= in_pos;
					out_char <= "001111";
				when b"001100010011" => --U
					out_pos <= in_pos;
					out_char <= "010101";

				when b"001100010101" => --L
					out_pos <= in_pos;
					out_char <= "001100"; 
				when b"001100010110" => --O
					out_pos <= in_pos;
					out_char <= "001111";
				when b"001100010111" => --S
					out_pos <= in_pos;
					out_char <= "010011";					
				when b"001100011000" => --T
					out_pos <= in_pos;
					out_char <= "010100";
--------------------------------------------------------

				when b"001110010001" => --S
					out_pos <= in_pos;
					out_char <= "010011";
				when b"001110010010" => --C
					out_pos <= in_pos;
					out_char <= "000011";
				when b"001110010011" => --O
					out_pos <= in_pos;
					out_char <= "001111";
				when b"001110010100" => --R
					out_pos <= in_pos;
					out_char <= "010010";
				when b"001110010101" => --E
					out_pos <= in_pos;
					out_char <= "000101";
				when b"001110010110" => --(-)
					out_pos <= in_pos;
					out_char <= "101101";
				when b"001110010111" => --X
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
				when b"001110011000" => --X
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