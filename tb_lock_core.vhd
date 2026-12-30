library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity tb_lock_core is end entity;
architecture test of tb_lock_core is
  signal clk : std_logic := '0';
  signal reset, valid : std_logic := '0';
  signal tick : std_logic := '1';
  signal idx : unsigned(3 downto 0) := (others => '0');
  signal unlocked, alert : std_logic;
  signal count : unsigned(2 downto 0);
begin
  clk <= not clk after 5 ns;
  dut : entity work.lock_core
    generic map (UNLOCK_CYCLES => 10, LOCKOUT_CYCLES => 20)
    port map (clk, reset, valid, tick, idx, unlocked, alert, count);
  process
    procedure press(k : natural) is
    begin
      wait until falling_edge(clk);
      idx <= to_unsigned(k,4);
      valid <= '1';
      wait until falling_edge(clk);
      valid <= '0';
    end procedure;
    procedure attempt(a,b,c,d : natural) is
    begin
      press(a); press(b); press(c); press(d);
    end procedure;
  begin
    reset <= '1';
    wait until falling_edge(clk);
    reset <= '0';
    attempt(0,1,2,4);
    assert unlocked = '1' and alert = '0' report "Correct PIN did not unlock" severity failure;
    wait for 110 ns;
    assert unlocked = '0' report "Unlock timeout failed" severity failure;
    attempt(1,1,1,1);
    attempt(1,1,1,1);
    attempt(1,1,1,1);
    assert alert = '1' and unlocked = '0' report "Lockout failed" severity failure;
    attempt(0,1,2,4);
    assert alert = '1' and unlocked = '0' report "Lockout accepted PIN" severity failure;
    wait for 210 ns;
    assert alert = '0' report "Lockout timeout failed" severity failure;
    press(0); press(1); press(12);
    assert count = 0 report "Clear failed" severity failure;
    press(0);
    reset <= '1';
    wait until falling_edge(clk);
    reset <= '0';
    assert count = 0 and unlocked = '0' and alert = '0'
      report "Master reset failed" severity failure;
    report "PASS: lock core" severity note;
    std.env.stop;
    wait;
  end process;
end architecture;
