library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Nave is
port
(
    clock, reset: in std_logic; 
	tecla_d, tecla_a: in std_logic;
    in_state: in std_logic_vector (2 downto 0);
    pos_nav_p1, pos_nav_p2, pos_nav_p3, pos_nav_p4, pos_nav_p5, pos_nav_p6, pos_nav_p7, pos_nav_p8, pos_nav_p9: out std_logic_vector (11 downto 0)
);
end Nave;

architecture behavior of Nave is
    signal posicao_nave_p1: std_logic_vector(11 downto 0) := b"011010010101";
    signal posicao_nave_p2: std_logic_vector(11 downto 0) := b"011011010101";
    signal posicao_nave_p3: std_logic_vector(11 downto 0) := b"011100010101";
    signal posicao_nave_p4: std_logic_vector(11 downto 0) := b"011011010100";
    signal posicao_nave_p5: std_logic_vector(11 downto 0) := b"011011010110";
    signal posicao_nave_p6: std_logic_vector(11 downto 0) := b"011100010100";
    signal posicao_nave_p7: std_logic_vector(11 downto 0) := b"011100010011";
    signal posicao_nave_p8: std_logic_vector(11 downto 0) := b"011100010110";
    signal posicao_nave_p9: std_logic_vector(11 downto 0) := b"011100010111";
    signal tiro_pos: std_logic_vector(11 downto 0) := (others => '0'); -- Posição atual do tiro
    signal somarC: std_logic_vector(11 downto 0) := b"000000000001";
    signal aux1: std_logic_vector(11 downto 0) := b"011100100111";
    signal aux2: std_logic_vector(11 downto 0) := b"011100000000";
    signal tecla_d_last: std_logic := '0'; -- Para armazenar o último estado de tecla_d
    signal tecla_a_last: std_logic := '0'; -- Para armazenar o último estado de tecla_a

begin
    process(in_state)
    begin
		if reset = '1' then
			posicao_nave_p1 <= b"011010010101";
            posicao_nave_p2 <= b"011011010101";
            posicao_nave_p3 <= b"011100010101";
            posicao_nave_p4 <= b"011011010100";
            posicao_nave_p5 <= b"011011010110";
            posicao_nave_p6 <= b"011100010100";
            posicao_nave_p7 <= b"011100010011"; -- Ponta Esquerda
            posicao_nave_p8 <= b"011100010110";
            posicao_nave_p9 <= b"011100010111"; -- Ponta Direita
            tiro_pos <= (others => '0');
            tecla_d_last <= '0';
            tecla_a_last <= '0';            
        elsif (falling_edge(clock) and in_state = "001") then
			if tecla_d = '1' and tecla_d_last = '0' then
				if unsigned(posicao_nave_p9) < unsigned(aux1) then
					posicao_nave_p1 <= std_logic_vector(unsigned(posicao_nave_p1) + unsigned(somarC));
					posicao_nave_p2 <= std_logic_vector(unsigned(posicao_nave_p2) + unsigned(somarC));
					posicao_nave_p3 <= std_logic_vector(unsigned(posicao_nave_p3) + unsigned(somarC));
					posicao_nave_p4 <= std_logic_vector(unsigned(posicao_nave_p4) + unsigned(somarC));
					posicao_nave_p5 <= std_logic_vector(unsigned(posicao_nave_p5) + unsigned(somarC));
					posicao_nave_p6 <= std_logic_vector(unsigned(posicao_nave_p6) + unsigned(somarC));
					posicao_nave_p7 <= std_logic_vector(unsigned(posicao_nave_p7) + unsigned(somarC));
					posicao_nave_p8 <= std_logic_vector(unsigned(posicao_nave_p8) + unsigned(somarC));
					posicao_nave_p9 <= std_logic_vector(unsigned(posicao_nave_p9) + unsigned(somarC));
				end if;
			end if;
			if tecla_a = '1' and tecla_a_last = '0' then
				if unsigned(posicao_nave_p7) > unsigned(aux2) then
					posicao_nave_p1 <= std_logic_vector(unsigned(posicao_nave_p1) - unsigned(somarC));
					posicao_nave_p2 <= std_logic_vector(unsigned(posicao_nave_p2) - unsigned(somarC));
					posicao_nave_p3 <= std_logic_vector(unsigned(posicao_nave_p3) - unsigned(somarC));
					posicao_nave_p4 <= std_logic_vector(unsigned(posicao_nave_p4) - unsigned(somarC));
					posicao_nave_p5 <= std_logic_vector(unsigned(posicao_nave_p5) - unsigned(somarC));
					posicao_nave_p6 <= std_logic_vector(unsigned(posicao_nave_p6) - unsigned(somarC));
					posicao_nave_p7 <= std_logic_vector(unsigned(posicao_nave_p7) - unsigned(somarC));
					posicao_nave_p8 <= std_logic_vector(unsigned(posicao_nave_p8) - unsigned(somarC));
					posicao_nave_p9 <= std_logic_vector(unsigned(posicao_nave_p9) - unsigned(somarC));
				end if;
			end if;
			tecla_d_last <= tecla_d;
			tecla_a_last <= tecla_a;
			
			-- Atualiza os sinais de saída
			pos_nav_p1 <= posicao_nave_p1;
			pos_nav_p2 <= posicao_nave_p2;
			pos_nav_p3 <= posicao_nave_p3;
			pos_nav_p4 <= posicao_nave_p4;
			pos_nav_p5 <= posicao_nave_p5;
			pos_nav_p6 <= posicao_nave_p6;
			pos_nav_p7 <= posicao_nave_p7;
			pos_nav_p8 <= posicao_nave_p8;
			pos_nav_p9 <= posicao_nave_p9;          
        end if;
    end process;
end behavior;
