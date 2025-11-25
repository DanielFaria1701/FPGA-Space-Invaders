library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Disparo is
port
(
    clock, reset: in std_logic; 
	tecla_w: in std_logic;
    in_state: in std_logic_vector (2 downto 0);
    pos_nav_p1: in std_logic_vector (11 downto 0);
    pos_tiro: out std_logic_vector (11 downto 0)
);
end Disparo;

architecture behavior of Disparo is
    signal tiro_pos: std_logic_vector(11 downto 0) := (others => '0'); -- Posição atual do tiro
    signal somarL: std_logic_vector(11 downto 0) := b"000001000000";
    signal tecla_w_last: std_logic := '0'; -- Para armazenar o último estado de tecla_w
    signal tiro_ativo: std_logic := '0'; -- Indica se um tiro está em curso

begin
    process(in_state)
    begin
		if reset = '1' then
			tiro_pos <= (others => '0');
			tiro_ativo <= '0';
			tecla_w_last <= '0'; 
        elsif (falling_edge(clock) and in_state = "001") then
			if tiro_ativo = '1' then
				tiro_pos <= std_logic_vector(unsigned(tiro_pos) - unsigned(somarL));
				if tiro_pos(11 downto 6) = "000000"  then
					tiro_ativo <= '0'; -- Desativa o tiro quando sair da tela
				end if;
			end if;                
			
			
			if tiro_ativo = '0' and tecla_w = '1' and tecla_w_last = '0' then
				tiro_ativo <= '1';
				tiro_pos <= std_logic_vector(unsigned(pos_nav_p1) - unsigned(somarL)); -- Dispara o tiro da posição acima da nave
			end if;
			tecla_w_last <= tecla_w;

			-- Atualiza os sinais de saída
			pos_tiro <= tiro_pos;
        end if;
    end process;
end behavior;
