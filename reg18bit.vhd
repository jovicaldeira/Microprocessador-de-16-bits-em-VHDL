library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity reg18bit is 
    port( clk     : in  std_logic;
          reset   : in  std_logic;
          wr_en   : in  std_logic;
          data_in : in  unsigned(17 downto 0);
          data_out: out unsigned(17 downto 0)
    );
end entity;

architecture a_reg18bit of reg18bit is
    signal regist: unsigned(17 downto 0);
begin
    process(clk, reset) 
    begin
        if reset='1' then
            regist <= "000000000000000000";
        elsif falling_edge(clk) then 
            if wr_en='1' then
                regist <= data_in;
            end if;
        end if;
    end process;

    data_out <= regist;
end architecture;
