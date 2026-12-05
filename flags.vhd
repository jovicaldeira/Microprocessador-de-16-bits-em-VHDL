library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity flags is
    port( mux_output       : in unsigned(15 downto 0);
          negative     : out std_logic;
          zero         : out std_logic
    );
end entity;

architecture a_flags of flags is
    begin 
        --Copia o sinal da saída.  
        negative <= mux_output(15);

        --Se a saída do mux, ou seja, a saída da ULA for = 0, a flag é acionada.
        zero <= '1' when (mux_output = "0000000000000000") else
                '0';
    end architecture;
