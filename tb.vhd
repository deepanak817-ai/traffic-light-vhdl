library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb is
end tb;

architecture sim of tb is
    signal clk : STD_LOGIC := '0';
    signal reset : STD_LOGIC := '1';
    signal red, yellow, green : STD_LOGIC;
begin
    uut: entity work.traffic_light
        port map (clk => clk, reset => reset, red => red, yellow => yellow, green => green);

    process
    begin
        for i in 0 to 60 loop
            clk <= '0';
            wait for 5 ns;
            clk <= '1';
            wait for 5 ns;
        end loop;
        wait;
    end process;

    process
    begin
        wait for 20 ns;
        reset <= '0';
        wait for 600 ns;
        wait;
    end process;
end sim;
