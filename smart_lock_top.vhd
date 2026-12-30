library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity smart_lock_top is
  generic (CLK_HZ : positive := 50000000);
  port (clk : in std_logic;
        master_reset : in std_logic;
        keypad_cols : in std_logic_vector(3 downto 0);
        keypad_rows : out std_logic_vector(3 downto 0);
        seg : out std_logic_vector(6 downto 0);
        an : out std_logic_vector(3 downto 0);
        unlock_led, alarm_led : out std_logic);
end entity;

architecture rtl of smart_lock_top is
  signal reset_meta, reset_sync : std_logic := '1';
  signal key_valid, unlocked, alert : std_logic;
  signal key_index : unsigned(3 downto 0);
  signal entered : unsigned(2 downto 0);
  constant MS_DIV : positive := CLK_HZ / 1000;
  signal ms_count : natural range 0 to MS_DIV-1 := 0;
  signal ms_tick : std_logic := '0';
begin
  -- Active-high master reset, synchronized to the board clock.
  process(clk)
  begin
    if rising_edge(clk) then
      reset_meta <= master_reset;
      reset_sync <= reset_meta;
    end if;
  end process;
  assert CLK_HZ mod 1000 = 0 and CLK_HZ >= 4000
    report "CLK_HZ must be a multiple of 1000 and at least 4000" severity failure;
  process(clk)
  begin
    if rising_edge(clk) then
      ms_tick <= '0';
      if reset_sync = '1' then
        ms_count <= 0;
      elsif ms_count = MS_DIV-1 then
        ms_count <= 0;
        ms_tick <= '1';
      else
        ms_count <= ms_count + 1;
      end if;
    end if;
  end process;
  scanner : entity work.keypad_scan
    generic map (CLK_HZ => CLK_HZ)
    port map (clk, reset_sync, keypad_cols, keypad_rows, key_valid, key_index);
  controller : entity work.lock_core
    generic map (UNLOCK_CYCLES => 5000,
                 LOCKOUT_CYCLES => 30000)
    port map (clk, reset_sync, key_valid, ms_tick, key_index, unlocked, alert, entered);
  display_unit : entity work.seven_segment
    generic map (CLK_HZ => CLK_HZ)
    port map (clk, reset_sync, unlocked, alert, entered, seg, an);
  unlock_led <= unlocked;
  alarm_led <= alert;
end architecture;

