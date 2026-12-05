library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity demux1x2 is
    port( sel           : in   std_logic;
          outp0,outp1   : out  std_logic;
          inp           : in   std_logic
    );
end entity;

architecture a_demux1x2 of demux1x2 is
    begin
        outp0  <= inp  when sel = '0' else '0';
        outp1  <= inp  when sel = '1' else '0';
end architecture;
