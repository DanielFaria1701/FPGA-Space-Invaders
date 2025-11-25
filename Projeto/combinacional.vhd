library ieee;
use ieee.std_logic_1164.all;

entity combinacional is
port 
(
	clk: in std_logic;
	Q : in std_logic_vector (2 downto 0);
	click_1, click_2, enter, win, lose: in std_logic;
	reset: out std_logic;
	S: out std_logic_vector (2 downto 0)
);
end combinacional;


architecture comp of combinacional is
begin
next_state: process (Q,click_1, click_2, enter)
begin 
	S(2) <= (not (Q(2)) and not(Q(1)) and not(Q(0)) and not(click_1) and click_2) or (Q(2) and not(Q(1)) and not(Q(0)) and not(enter));
	
	S(1) <= (not (Q(2)) and not(Q(1)) and Q(0) and win) or (not (Q(2)) and not(Q(1)) and Q(0) and lose) or (not(Q(2)) and Q(1) and not(Q(0)) and not(enter)) or (not(Q(2)) and Q(1) and Q(0) and not(enter));
	
	S(0) <= (not(Q(2)) and not(Q(1)) and not(Q(0)) and click_1) or (not (Q(2)) and not(Q(1)) and Q(0) and lose) or (not (Q(2)) and not(Q(1)) and Q(0) and not(win) and not(lose)) or (not(Q(2)) and Q(1) and Q(0) and not(enter));

    reset <= not(Q(2)) and not(Q(1)) and not(Q(0));
end process next_state;
end comp;