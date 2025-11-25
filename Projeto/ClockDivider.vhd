library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ClockDivider is
    generic (
        DIVISOR : integer := 50000000  -- Ajuste este valor conforme necessário
    );
    port (
        clk_in : in std_logic;
        reset  : in std_logic;
        clk_out : out std_logic
    );
end ClockDivider;

architecture Behavioral of ClockDivider is
    signal counter: integer := 0;
    signal clk_div: std_logic := '0';
begin
    process(clk_in, reset)
    begin
        if reset = '1' then
            counter <= 0;
            clk_div <= '0';
        elsif rising_edge(clk_in) then
            if counter = (DIVISOR / 2 - 1) then
                clk_div <= not clk_div;
                counter <= 0;
            else
                counter <= counter + 1;
            end if;
        end if;
    end process;
    clk_out <= clk_div;
end Behavioral;
