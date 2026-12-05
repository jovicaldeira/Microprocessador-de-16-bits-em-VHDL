library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity reg16bit is 
    port( clk     : in  std_logic;
          reset   : in  std_logic;
          wr_en   : in  std_logic;
          data_in : in  unsigned(15 downto 0);
          data_out: out unsigned(15 downto 0)
    );
end entity;

architecture a_reg16bit of reg16bit is
    signal regist: unsigned(15 downto 0);
begin
    process(clk, reset) 
    begin
        if reset='1' then
            regist <= "0000000000000000";
        elsif rising_edge(clk) then 
            if wr_en='1' then
                regist <= data_in;
            end if;
        end if;
    end process;

    data_out <= regist;
end architecture;
