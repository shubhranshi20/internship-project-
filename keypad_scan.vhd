library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity keypad_scan is
  generic (CLK_HZ : positive := 50000000;
           ROW_HZ : positive := 1000;
           STABLE_FRAMES : positive := 5);
  port (clk, reset : in std_logic;
        cols : in std_logic_vector(3 downto 0);
        rows : out std_logic_vector(3 downto 0);
        key_valid : out std_logic;
        key_index : out unsigned(3 downto 0));
end entity;

architecture rtl of keypad_scan is
  constant DIVISOR : positive := CLK_HZ / ROW_HZ;
  signal divider : natural range 0 to DIVISOR-1 := 0;
  signal row_idx : natural range 0 to 3 := 0;
  signal col_meta, col_sync : std_logic_vector(3 downto 0) := (others => '1');
  signal frame, candidate, stable : std_logic_vector(15 downto 0) := (others => '0');
  signal repeats : natural range 0 to STABLE_FRAMES := 0;
begin
  assert CLK_HZ >= ROW_HZ and CLK_HZ mod ROW_HZ = 0
    report "CLK_HZ must be a positive multiple of ROW_HZ" severity failure;
  process(all)
    variable r : std_logic_vector(3 downto 0);
  begin
    r := (others => '1');
    r(row_idx) := '0';
    rows <= r;
  end process;
  process(clk)
    variable sampled : std_logic_vector(15 downto 0);
    variable hits : natural range 0 to 16;
    variable idx : natural range 0 to 15;
  begin
    if rising_edge(clk) then
      col_meta <= cols;
      col_sync <= col_meta;
      key_valid <= '0';
      if reset = '1' then
        divider <= 0;
        row_idx <= 0;
        frame <= (others => '0');
        candidate <= (others => '0');
        stable <= (others => '0');
        repeats <= 0;
        key_index <= (others => '0');
      elsif divider = DIVISOR-1 then
        divider <= 0;
        sampled := frame;
        sampled(row_idx*4+3 downto row_idx*4) := not col_sync;
        frame <= sampled;
        if row_idx = 3 then
          row_idx <= 0;
          frame <= (others => '0');
          if sampled /= candidate then
            candidate <= sampled;
            repeats <= 1;
          elsif repeats < STABLE_FRAMES then
            repeats <= repeats + 1;
          end if;
          -- Commit after STABLE_FRAMES matching full scans.
          if (sampled = candidate and repeats >= STABLE_FRAMES-1)
             or (STABLE_FRAMES = 1) then
            if sampled /= stable then
              stable <= sampled;
              hits := 0;
              idx := 0;
              for i in 0 to 15 loop
                if sampled(i) = '1' then
                  hits := hits + 1;
                  idx := i;
                end if;
              end loop;
              -- Reject multi-key frames. Require release before another key.
              if hits = 1 and stable = x"0000" then
                key_index <= to_unsigned(idx, 4);
                key_valid <= '1';
              end if;
            end if;
          end if;
        else
          row_idx <= row_idx + 1;
        end if;
      else
        divider <= divider + 1;
      end if;
    end if;
  end process;
end architecture;
