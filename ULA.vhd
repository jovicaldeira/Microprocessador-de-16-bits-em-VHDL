library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ULA is 
    port(input1,input2                : in unsigned(15 downto 0);
         op_selector                  : in unsigned(2 downto 0);
         output1                      : out unsigned(15 downto 0);
         carry,overflow,zero,neg      : out std_logic
    );
end entity;

architecture a_ULA of ULA is 
    component basic_ops is
        port( input1, input2 : in  unsigned(15 downto 0);
              sum, subt      : out unsigned(15 downto 0);
              comparator     : out unsigned(15 downto 0);
              carry_sum      : out std_logic;
              carry_subt     : out std_logic;
              overflow       : out std_logic
        );            
    end component;

    component flags is
        port( mux_output   : in  unsigned(15 downto 0);
              negative     : out std_logic;
              zero         : out std_logic
        );
    end component;
    
    component mux8x1 is
    port( sel                                                   : in  unsigned(2 downto 0);
          inp0,inp1,inp2,inp3,inp4,inp5,inp6,inp7               : in  unsigned(15 downto 0);
          outp                                                  : out unsigned(15 downto 0)
    );
    end component;

    component bitshift is 
    port( 
        shift_in  : in  unsigned(15 downto 0); 
        shift_out : out unsigned(15 downto 0)  
    );
    end component;

    signal  sum_signal,subt_signal,bitshift_signal,comparator_signal,output_signal: unsigned(15 downto 0);
    signal  carry_sum_signal,carry_subt_signal                                    : std_logic;

    begin
        basic_operations: basic_ops port map(input1=>input1,input2=>input2,sum=>sum_signal,subt=>subt_signal,comparator=>comparator_signal,carry_sum=>carry_sum_signal,carry_subt=>carry_subt_signal,overflow=>overflow);
        flag:             flags     port map(mux_output=>output_signal,negative=>neg,zero=>zero);
        mux:              mux8x1    port map(sel=>op_selector,inp0=>sum_signal,inp1=>subt_signal,inp2=>comparator_signal,inp3=>bitshift_signal,inp4=>input2,inp5=>"0000000000000000",inp6=>"0000000000000000",inp7=>"0000000000000000",outp=>output_signal);
        shift:            bitshift  port map(shift_in=>input1,shift_out=>bitshift_signal);
        output1 <= output_signal;
        
        carry <= carry_sum_signal  when op_selector = "000" else
         carry_subt_signal when op_selector = "001" or op_selector = "010" else
         '0';
end architecture;
