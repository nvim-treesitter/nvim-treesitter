entity counter is
  port (
    clk : in std_logic;
    q : out std_logic
  );
end entity;

architecture rtl of counter is
  signal count : integer := 0;
begin
  process (clk)
  begin
    if rising_edge(clk) then
      count <= count + 1;
    else
      count <= 0;
    end if;
  end process;
end architecture;
