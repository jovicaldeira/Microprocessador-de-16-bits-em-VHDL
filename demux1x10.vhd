library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity demux1x10 is
    port( sel                                                           : in   unsigned(4 downto 0);
          outp0,outp1,outp2,outp3,outp4,outp5,outp6,outp7               : out  std_logic;
          outp8,outp9                                                   : out  std_logic;
          inp                                                           : in   std_logic
    );
end entity;

architecture a_demux1x10 of demux1x10 is
begin
    outp0  <= inp  when sel = "00000" else '0';
    outp1  <= inp  when sel = "00001" else '0';
    outp2  <= inp  when sel = "00010" else '0';
    outp3  <= inp  when sel = "00011" else '0';
    outp4  <= inp  when sel = "00100" else '0';
    outp5  <= inp  when sel = "00101" else '0';
    outp6  <= inp  when sel = "00110" else '0';
    outp7  <= inp  when sel = "00111" else '0'; 
    outp8  <= inp  when sel = "01000" else '0';
    outp9  <= inp  when sel = "01001" else '0';
end architecture;
