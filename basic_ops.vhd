library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity basic_ops is
    port( input1, input2 : in  unsigned(15 downto 0);
          sum, subt      : out unsigned(15 downto 0);
          comparator     : out unsigned(15 downto 0);
          carry_sum      : out std_logic;
          carry_subt     : out std_logic;
          overflow       : out std_logic
        );
end entity;

architecture a_basic_ops of basic_ops is
    
    signal sum_signal,subt_signal: unsigned(15 downto 0);

    begin
        --Soma e subtração com a biblioteca.
        sum_signal  <= input1 + input2;
        subt_signal <= input1 - input2; 

        sum  <= sum_signal;
        subt <= subt_signal;

        --Se a diferença for negativa, input1 não é maior,
        --mas se for positiva, input2 é maior.
        comparator <= "0000000000000000" when subt_signal(15) = '1' else
                      "0000000000000001";
        
        --Se a entrada for maior que a soma, 
        --falta um bit para representar ela,
        --então tem carry na soma.
        carry_sum <= '1' when input1 > sum_signal else 
                     '0';
                     
        --Se o subtrator for maior que o 
        --subtraído, o número deveria ser negativo,
        --logo tem carry na subtração.
        carry_subt <= '1' when input2 > input1 else
                      '0';

        --Caso ambas entradas possuam o mesmo sinal,
        --mas a saída um diferente, houve overflow.
        overflow <= '1' when (input1(15) xor input2(15))='0' and (input1(15) xor sum_signal(15))='1' else
                    '0';

        end architecture; 
