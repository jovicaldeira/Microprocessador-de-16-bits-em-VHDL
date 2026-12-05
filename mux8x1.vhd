library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mux8x1 is
    port( sel                                      : in  unsigned(2 downto 0);
          inp0,inp1,inp2,inp3,inp4,inp5,inp6,inp7  : in  unsigned(15 downto 0);
          outp                                     : out unsigned(15 downto 0)
    );
end entity;

architecture a_mux8x1 of mux8x1 is
    begin 
        outp <= inp0  when sel = "000" else
                inp1  when sel = "001" else
                inp2  when sel = "010" else
                inp3  when sel = "011" else
                inp4  when sel = "100" else
                inp5  when sel = "101" else
                inp6  when sel = "110" else
                inp7  when sel = "111" else
                "0000000000000000";
end architecture;
