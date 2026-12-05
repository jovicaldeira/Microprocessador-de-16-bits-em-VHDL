library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mux10x1 is
    port( sel                                                   : in  unsigned(4 downto 0);
          inp0,inp1,inp2,inp3,inp4,inp5,inp6,inp7               : in  unsigned(15 downto 0);
          inp8,inp9                                             : in  unsigned(15 downto 0);
          outp                                                  : out unsigned(15 downto 0)
    );
end entity;

architecture a_mux10x1 of mux10x1 is
begin 
    outp <= inp0   when sel = "00000" else
            inp1   when sel = "00001" else
            inp2   when sel = "00010" else
            inp3   when sel = "00011" else
            inp4   when sel = "00100" else
            inp5   when sel = "00101" else
            inp6   when sel = "00110" else
            inp7   when sel = "00111" else
            inp8   when sel = "01000" else
            inp9   when sel = "01001" else
            "0000000000000000";
end architecture;
