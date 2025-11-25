library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity HighScores_Logic is
    Port (
        clk         : in std_logic;
        in_state	: in std_logic_vector (2 downto 0);
        out_score   : in std_logic_vector(4 downto 0);
        score0, score1, score2, score3, score4, score5, score6, score7, score8 : out std_logic_vector(4 downto 0)        
    );
end HighScores_Logic;

architecture Behavioral of HighScores_Logic is
    type ScoreArray is array (0 to 8) of integer range 0 to 99;
	signal scores: ScoreArray := (others => 0); -- Array para os 9 scores mais altos
	signal teste: ScoreArray := (others => 0); -- Array para os 9 scores mais altos
begin
    process(clk)
    begin
        if falling_edge(clk)and (in_state = "001" or in_state = "100") then
            --for i in 0 to 8 loop
   			teste(0) <= to_integer(unsigned(out_score));
                if teste(0) > scores(0) then
                    score0 <= out_score;
                end if;
            --end loop;
        end if;
    end process;
end Behavioral;
