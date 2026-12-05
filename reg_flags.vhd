library ieee;
use ieee.std_logic_1164.all;

entity reg_flags is
    port(
        clk   : in  std_logic;
        reset : in  std_logic;
        wr_en : in  std_logic;
        c_in  : in  std_logic;
        z_in  : in  std_logic;
        c_out : out std_logic;
        z_out : out std_logic
    );
end entity;

architecture a_reg_flags of reg_flags is
    signal z_reg: std_logic := '0';
    signal c_reg: std_logic := '0';
begin
    process(clk, reset)
    begin
        if reset = '1' then
            c_reg <= '0';
            z_reg <= '0';
        elsif rising_edge(clk) then
            if wr_en = '1' then
                c_reg <= c_in;
                z_reg <= z_in;
            end if;
        end if;
    end process;

    c_out <= c_reg;
    z_out <= z_reg;
end architecture;