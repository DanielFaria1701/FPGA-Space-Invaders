library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity Disparo_Inimigo is
port
(
    clock, reset: in std_logic; 
    in_state: in std_logic_vector (2 downto 0);
    pos_tiro1, pos_tiro2, pos_tiro3: out std_logic_vector (11 downto 0);
    inimigo_select1, inimigo_select2, inimigo_select3: out std_logic_vector (4 downto 0);
    inimigo_status: in std_logic_vector(23 downto 0)
);
end Disparo_Inimigo;

architecture behavior of Disparo_Inimigo is
    signal tiro_pos1, tiro_pos2, tiro_pos3: std_logic_vector(11 downto 0) := (others => '1'); -- Posição atual do tiro
    signal somarL: std_logic_vector(11 downto 0) := b"000001000000";
    signal tiro_ativo1, tiro_ativo2, tiro_ativo3: std_logic := '0'; -- Indica se um tiro está em curso
    type tabela_inimigos is array (0 to 23) of std_logic_vector(11 downto 0);
	signal inimigos : tabela_inimigos := (0 => "000011000011", 1 => "000011001000", 2 => "000011001101", 3 => "000011010010",
	4 => "000011010111", 5 => "000011011100", 6 => "000011100001", 7 => "000011100110", 8 => "000110000011", 
	9 => "000110001000", 10 => "000110001101", 11 => "000110010010", 12 => "000110010111", 13 => "000110011100",
	14 => "000110100001", 15 => "000110100110", 16 => "001001000011", 17 => "001001001000", 18 => "001001001101", 
	19 => "001001010010", 20 => "001001010111", 21 => "001001011100", 22 => "001001100001", 23 => "001001100110");
    signal lfsr: std_logic_vector(4 downto 0) := "00001"; -- LFSR inicializado
    signal random_index1, random_index2, random_index3: integer range 0 to 23;
        
    function lfsr_next(lfsr: std_logic_vector(4 downto 0)) return std_logic_vector is
        variable lfsr_var: std_logic_vector(4 downto 0);
    begin
        lfsr_var := lfsr;
        lfsr_var := lfsr_var(3 downto 0) & (lfsr_var(4) xor lfsr_var(2));
        return lfsr_var;
    end function;
begin
    process(in_state)
    begin
		if reset = '1' then
            tiro_pos1 <= (others => '1');
            tiro_pos2 <= (others => '1');
            tiro_pos3 <= (others => '1');
            tiro_ativo1 <= '0';
            tiro_ativo2 <= '0';
            tiro_ativo3 <= '0';
            lfsr <= "00001";
        elsif (falling_edge(clock) and in_state = "001") then
			if tiro_ativo1 = '1' then
				tiro_pos1 <= std_logic_vector(unsigned(tiro_pos1) + unsigned(somarL));
				if tiro_pos1(11 downto 6) = "011101" then
					tiro_ativo1 <= '0'; -- Desativa o tiro quando sair da tela
				end if;
			end if;
			
			if tiro_ativo2 = '1' then
				tiro_pos2 <= std_logic_vector(unsigned(tiro_pos2) + unsigned(somarL));
				if tiro_pos2(11 downto 6) = "011101" then
					tiro_ativo2 <= '0'; -- Desativa o tiro quando sair da tela
				end if;
			end if;                     
			
			if tiro_ativo3 = '1' then
				tiro_pos3 <= std_logic_vector(unsigned(tiro_pos3) + unsigned(somarL));
				if tiro_pos3(11 downto 6) = "011101" then
					tiro_ativo3 <= '0'; -- Desativa o tiro quando sair da tela
				end if;
			end if;     
			
			if tiro_ativo1 = '0' and tiro_ativo2 = '0' and tiro_ativo3 = '0' then
				-- Atualiza LFSR
				lfsr <= lfsr_next(lfsr);
				random_index1 <= to_integer(unsigned(lfsr(4 downto 0))) mod 24; -- Índice entre 0 e 23
				random_index2 <= (random_index1 + 1) mod 24; -- Índice entre 0 e 23
				random_index3 <= (random_index2 + 1) mod 24; -- Índice entre 0 e 23
				
				tiro_ativo1 <= '1';
				tiro_ativo2 <= '1';
				tiro_ativo3 <= '1';
				
				inimigo_select1 <= std_logic_vector(to_unsigned(random_index1, 5)); 
				inimigo_select2 <= std_logic_vector(to_unsigned(random_index2, 5)); 
				inimigo_select3 <= std_logic_vector(to_unsigned(random_index3, 5)); 
				
				tiro_pos1 <= std_logic_vector(unsigned(inimigos(random_index1)) + unsigned(somarL)); -- Dispara o tiro da posição acima da nave
				tiro_pos2 <= std_logic_vector(unsigned(inimigos(random_index2)) + unsigned(somarL)); -- Dispara o tiro da posição acima da nave
				tiro_pos3 <= std_logic_vector(unsigned(inimigos(random_index3)) + unsigned(somarL)); -- Dispara o tiro da posição acima da nave				
			end if;

			-- Atualiza os sinais de saída
			pos_tiro1 <= tiro_pos1;
			pos_tiro2 <= tiro_pos2;
			pos_tiro3 <= tiro_pos3;                            
        end if;
    end process;
end behavior;
