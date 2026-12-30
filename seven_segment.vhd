library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity seven_segment is
  generic (CLK_HZ : positive := 50000000);
  port (clk, reset, unlocked, alert : in std_logic;
        digits_entered : in unsigned(2 downto 0);
        seg : out std_logic_vector(6 downto 0);
        an : out std_logic_vector(3 downto 0));
end entity;

architecture rtl of seven_segment is
  constant DIVISOR : positive := CLK_HZ / 4000;
  signal divider : natural range 0 to DIVISOR-1 := 0;
  signal digit : natural range 0 to 3 := 0;
  -- Active-low segments in abcdefg order, common-anode display.
  constant SEG_ZERO : std_logic_vector(6 downto 0) := "0000001";
  function number(n : natural) return std_logic_vector is
  begin
    case n is
      when 0 => return "0000001";
      when 1 => return "1001111";
      when 2 => return "0010010";
      when 3 => return "0000110";
      when others => return "1111111";
    end case;
  end function;
begin
  assert CLK_HZ >= 4000 report "CLK_HZ must be at least 4000" severity failure;
  process(clk)
  begin
    if rising_edge(clk) then
      if reset = '1' then
        divider <= 0;
        digit <= 0;
      elsif divider = DIVISOR-1 then
        divider <= 0;
        if digit = 3 then digit <= 0; else digit <= digit + 1; end if;
      else
        divider <= divider + 1;
      end if;
    end if;
  end process;
  process(all)
    variable enables : std_logic_vector(3 downto 0);
  begin
    enables := (others => '1');
    enables(digit) := '0';
    an <= enables;
    if alert = '1' then
      -- Display Err on the three rightmost digits.
      case digit is
        when 0 | 1 => seg <= "1111010"; -- r
        when 2 => seg <= "0110000";     -- E
        when others => seg <= "1111111";
      end case;
    elsif unlocked = '1' then
      -- OPEN, approximated with seven segments.
      case digit is
        when 3 => seg <= "0000001"; -- O
        when 2 => seg <= "0011000"; -- P
        when 1 => seg <= "0110000"; -- E
        when others => seg <= "1101010"; -- n
      end case;
    elsif digit = 0 then
      seg <= number(to_integer(digits_entered));
    else
      seg <= SEG_ZERO;
    end if;
  end process;
end architecture;
