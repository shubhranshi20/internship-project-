library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity tb_keypad_scan is end entity;
architecture test of tb_keypad_scan is
  signal clk : std_logic := '0';
  signal reset : std_logic := '1';
  signal cols, rows : std_logic_vector(3 downto 0);
  signal valid : std_logic;
  signal idx : unsigned(3 downto 0);
  signal pressed : integer range -1 to 15 := -1;
  signal events : natural := 0;
begin
  clk <= not clk after 5 ns;
  dut : entity work.keypad_scan
    generic map (CLK_HZ => 4000, ROW_HZ => 1000, STABLE_FRAMES => 3)
    port map (clk, reset, cols, rows, valid, idx);
  process(all)
    variable c : std_logic_vector(3 downto 0);
  begin
    c := (others => '1');
    if pressed >= 0 then
      if rows(pressed / 4) = '0' then c(pressed mod 4) := '0'; end if;
    end if;
    cols <= c;
  end process;
  process(clk)
  begin
    if rising_edge(clk) and valid = '1' then
      assert to_integer(idx) = 6 report "Wrong key index" severity failure;
      events <= events + 1;
    end if;
  end process;
  process
  begin
    wait for 40 ns;
    reset <= '0';
    pressed <= 6;
    wait for 800 ns;
    assert events = 1 report "Held key should generate one event" severity failure;
    pressed <= -1;
    wait for 800 ns;
    pressed <= 6;
    wait for 800 ns;
    assert events = 2 report "Repeated key after release failed" severity failure;
    report "PASS: keypad scanner" severity note;
    std.env.stop;
    wait;
  end process;
end architecture;
