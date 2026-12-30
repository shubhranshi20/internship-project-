library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity lock_core is
  generic (UNLOCK_CYCLES : positive := 250000000;
           LOCKOUT_CYCLES : positive := 1500000000);
  port (clk, reset : in std_logic;
        key_valid : in std_logic;
        timer_tick : in std_logic := '1';
        key_index : in unsigned(3 downto 0);
        unlocked, alert : out std_logic;
        digits_entered : out unsigned(2 downto 0));
end entity;

architecture rtl of lock_core is
  type state_t is (entry, open_state, blocked);
  signal state : state_t := entry;
  signal count : natural range 0 to 3 := 0;
  signal attempts : natural range 0 to 2 := 0;
  signal match_so_far : boolean := true;
  signal timer : natural range 0 to integer'high := 0;
  type code_t is array (0 to 3) of natural range 0 to 15;
  -- Key positions for PIN 1,2,3,4 on a standard 4x4 keypad.
  constant PIN : code_t := (0, 1, 2, 4);
begin
  unlocked <= '1' when state = open_state else '0';
  alert <= '1' when state = blocked else '0';
  digits_entered <= to_unsigned(count, 3);
  process(clk)
    variable good : boolean;
  begin
    if rising_edge(clk) then
      if reset = '1' then
        state <= entry;
        count <= 0;
        attempts <= 0;
        match_so_far <= true;
        timer <= 0;
      else
        case state is
          when entry =>
            if key_valid = '1' then
              if to_integer(key_index) = 12 then
                count <= 0;
                match_so_far <= true;
              else
                good := match_so_far and to_integer(key_index) = PIN(count);
                if count = 3 then
                  count <= 0;
                  match_so_far <= true;
                  if good then
                    attempts <= 0;
                    state <= open_state;
                    timer <= UNLOCK_CYCLES - 1;
                  elsif attempts = 2 then
                    attempts <= 0;
                    state <= blocked;
                    timer <= LOCKOUT_CYCLES - 1;
                  else
                    attempts <= attempts + 1;
                  end if;
                else
                  count <= count + 1;
                  match_so_far <= good;
                end if;
              end if;
            end if;
          when open_state | blocked =>
            if timer_tick = '1' then
              if timer = 0 then
                state <= entry;
              else
                timer <= timer - 1;
              end if;
            end if;
        end case;
      end if;
    end if;
  end process;
end architecture;

