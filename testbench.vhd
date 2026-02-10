library ieee;
use ieee.std_logic_1164.all;

entity tb_stopwatch_99 is
end entity;

architecture sim of tb_stopwatch_99 is
  signal clk : std_logic := '0';
  signal rst : std_logic := '1';
  signal run : std_logic := '0';

  signal hr_tens, hr_ones   : std_logic_vector(3 downto 0);
  signal min_tens, min_ones : std_logic_vector(3 downto 0);
  signal sec_tens, sec_ones : std_logic_vector(3 downto 0);
begin

  uut: entity work.stopwatch_99
    port map (clk, rst, run,
              hr_tens, hr_ones,
              min_tens, min_ones,
              sec_tens, sec_ones);

  -- 10 ms clock period
  clk <= not clk after 5 ms;

  -- stimulus
  process
  begin
    rst <= '1'; run <= '0';
    wait for 20 ms;

    rst <= '0'; run <= '1';
    wait for 620 ms ;  -- 62 cycles

    run <= '0';      -- optional: stop counting
    wait;
  end process;

end architecture sim;
