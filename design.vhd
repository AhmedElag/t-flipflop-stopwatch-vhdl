library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- HH:MM:SS stopwatch up to 99:59:59
entity stopwatch_99 is
  port (
    clk       : in  std_logic;  -- system clock
    rst       : in  std_logic;  -- async reset, active high
    run       : in  std_logic;  -- 1:counting, 0:paused

    hr_tens   : out std_logic_vector(3 downto 0); -- H2
    hr_ones   : out std_logic_vector(3 downto 0); -- H1
    min_tens  : out std_logic_vector(3 downto 0); -- M2
    min_ones  : out std_logic_vector(3 downto 0); -- M1
    sec_tens  : out std_logic_vector(3 downto 0); -- S2
    sec_ones  : out std_logic_vector(3 downto 0)  -- S1
  );
end entity stopwatch_99;

architecture rtl of stopwatch_99 is
  -- REGISTERS TO STORE THE CURRENT MOD-6 AND MOD-10 VALUES
  signal s_sec_ones : integer range 0 to 9 := 0;
  signal s_sec_tens : integer range 0 to 5 := 0;
  signal s_min_ones : integer range 0 to 9 := 0;
  signal s_min_tens : integer range 0 to 5 := 0;
  signal s_hr_ones  : integer range 0 to 9 := 0;
  signal s_hr_tens  : integer range 0 to 9 := 0;

begin

  -- main stopwatch process
  process (clk, rst)
  begin
    if rst = '1' then
      -- async reset to 00:00:00
      s_sec_ones <= 0;
      s_sec_tens <= 0;
      s_min_ones <= 0;
      s_min_tens <= 0;
      s_hr_ones  <= 0;
      s_hr_tens  <= 0;

    elsif rising_edge(clk) then
      if run = '1' then
        -- COUNTING / ROLLOVER LOGIC

        -- seconds ones (0..9)
        if s_sec_ones = 9 then
          s_sec_ones <= 0;

          -- seconds tens (0..5)
          if s_sec_tens = 5 then
            s_sec_tens <= 0;

            -- minutes ones (0..9)
            if s_min_ones = 9 then
              s_min_ones <= 0;

              -- minutes tens (0..5)
              if s_min_tens = 5 then
                s_min_tens <= 0;

                -- hours (0..99), freeze at 99:59:59
                -- when we are at 99:59:59, hold at max
                if (s_hr_tens = 9) and (s_hr_ones = 9) then
                  s_hr_tens <= 9;
                  s_hr_ones <= 9;
                -- otherwise normal BCD increment of hours
                elsif s_hr_ones = 9 then
                  s_hr_ones <= 0;
                  s_hr_tens <= s_hr_tens + 1;
                else
                  s_hr_ones <= s_hr_ones + 1;
                end if;

              else
                s_min_tens <= s_min_tens + 1;
              end if;

            else
              s_min_ones <= s_min_ones + 1;
            end if;

          else
            s_sec_tens <= s_sec_tens + 1;
          end if;

        else
          s_sec_ones <= s_sec_ones + 1;
        end if;

      end if; -- run
    end if; -- rst/clock
  end process;

  -- OUTPUTS (convert integer digits to 4-bit BCD)
  sec_ones <= std_logic_vector(to_unsigned(s_sec_ones, 4));
  sec_tens <= std_logic_vector(to_unsigned(s_sec_tens, 4));
  min_ones <= std_logic_vector(to_unsigned(s_min_ones, 4));
  min_tens <= std_logic_vector(to_unsigned(s_min_tens, 4));
  hr_ones  <= std_logic_vector(to_unsigned(s_hr_ones, 4));
  hr_tens  <= std_logic_vector(to_unsigned(s_hr_tens, 4));

end architecture rtl;
