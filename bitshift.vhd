library ieee; 
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bitshift is 
    port( 
        shift_in : in unsigned(15 downto 0); 
        shift_out : out unsigned(15 downto 0)  

    );
end entity;

architecture a_bitshift of bitshift is
begin
    
    shift_out(15) <= shift_in(14);
    shift_out(14) <= shift_in(13);
    shift_out(13) <= shift_in(12);
    shift_out(12) <= shift_in(11);
    shift_out(11) <= shift_in(10);
    shift_out(10) <= shift_in(9);
    shift_out(9)  <= shift_in(8);
    shift_out(8)  <= shift_in(7);
    shift_out(7)  <= shift_in(6);
    shift_out(6)  <= shift_in(5);
    shift_out(5)  <= shift_in(4);
    shift_out(4)  <= shift_in(3);
    shift_out(3)  <= shift_in(2);
    shift_out(2)  <= shift_in(1);
    shift_out(1)  <= shift_in(0);
    shift_out(0)  <= '0';
end architecture;
