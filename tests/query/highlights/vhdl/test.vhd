library ieee;
-- <- @keyword.import
--      ^^^^ @module.builtin
use ieee.std_logic_1164.all;

entity counter is
-- <- @keyword.type
--             ^^ @keyword
  generic (width : integer := 8);
--^^^^^^^ @keyword
--                 ^^^^^^^ @type.builtin
--                            ^ @number
  port (clk : in std_logic);
--^^^^ @keyword
--            ^^ @keyword.modifier
--               ^^^^^^^^^ @type.builtin
end entity;

architecture rtl of counter is
  signal count : integer := 0;
--^^^^^^ @keyword
begin
  process (clk)
--^^^^^^^ @keyword.coroutine
  begin
    if rising_edge(clk) and true then
--  ^^ @keyword.conditional
--     ^^^^^^^^^^^ @function.builtin
--                      ^^^ @keyword.operator
--                          ^^^^ @boolean
      for i in 0 to 3 loop
--          ^^ @keyword.repeat
--               ^^ @keyword.repeat
--    ^^^ @keyword.repeat
--                    ^^^^ @keyword.repeat
        count <= count + 1;
--            ^^ @operator
--                     ^ @operator
--                       ^ @number
      end loop;
    end if;
  end process;
end architecture;
