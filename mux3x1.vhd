library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mux3x1 is
    port( sel               : in  unsigned(1 downto 0);
          inp0,inp1,inp2    : in  unsigned(15 downto 0);
          outp              : out unsigned(15 downto 0)
    );
end entity;

architecture a_mux3x1 of mux3x1 is
    begin 
        outp <= inp0  when sel = "00" else
                inp1  when sel = "01" else
                inp2  when sel = "10" else
                "0000000000000000";
end architecture;
