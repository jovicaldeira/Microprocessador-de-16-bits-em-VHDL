library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity register_bank is
    port(clk               : in std_logic;
         wr_en             : in std_logic; 
         reset             : in std_logic;

         data_wr           : in  unsigned(15 downto 0);
         reg_wr            : in  unsigned(4 downto 0);
         reg_r1            : in  unsigned(4 downto 0);
         data_r1           : out unsigned(15 downto 0)
    );
end entity;

architecture a_register_bank of register_bank is
    component reg16bit is 
        port( clk     : in  std_logic;
              reset   : in  std_logic;
              wr_en   : in  std_logic;
              data_in : in  unsigned(15 downto 0);
              data_out: out unsigned(15 downto 0)
        );
    end component;

    component mux10x1 is
        port( sel                                                   : in  unsigned(4 downto 0);
              inp0,inp1,inp2,inp3,inp4,inp5,inp6,inp7               : in  unsigned(15 downto 0);
              inp8,inp9                                             : in  unsigned(15 downto 0);
              outp                                                  : out unsigned(15 downto 0)
        );
    end component;

    component demux1x10 is
        port( sel                                                           : in   unsigned(4 downto 0);
              outp0,outp1,outp2,outp3,outp4,outp5,outp6,outp7               : out  std_logic;
              outp8,outp9                                                   : out  std_logic;
              inp                                                           : in   std_logic
        );
    end component;
   
   
    signal demux_out0,demux_out1,demux_out2,demux_out3,demux_out4,demux_out5,demux_out6,demux_out7,demux_out8,demux_out9: std_logic;
    signal mux_in0,mux_in1,mux_in2,mux_in3,mux_in4,mux_in5,mux_in6,mux_in7,mux_in8,mux_in9: unsigned (15 downto 0);
    begin
        demux_write_enable: demux1x10 port map(sel=>reg_wr,inp=>wr_en,outp0=>demux_out0,outp1=>demux_out1,outp2=>demux_out2,outp3=>demux_out3,outp4=>demux_out4,outp5=>demux_out5,outp6=>demux_out6,outp7=>demux_out7,outp8=>demux_out8,outp9=>demux_out9);
        mux_data_r1:        mux10x1   port map(sel=>reg_r1,outp=>data_r1,inp0=>mux_in0,inp1=>mux_in1,inp2=>mux_in2,inp3=>mux_in3,inp4=>mux_in4,inp5=>mux_in5,inp6=>mux_in6,inp7=>mux_in7,inp8=>mux_in8,inp9=>mux_in9);
        

        x0:                 reg16bit  port map(clk=>clk, reset=>reset, wr_en=>demux_out0,  data_in=>data_wr, data_out=>mux_in0);
        x1:                 reg16bit  port map(clk=>clk, reset=>reset, wr_en=>demux_out1,  data_in=>data_wr, data_out=>mux_in1);
        x2:                 reg16bit  port map(clk=>clk, reset=>reset, wr_en=>demux_out2,  data_in=>data_wr, data_out=>mux_in2);
        x3:                 reg16bit  port map(clk=>clk, reset=>reset, wr_en=>demux_out3,  data_in=>data_wr, data_out=>mux_in3);
        x4:                 reg16bit  port map(clk=>clk, reset=>reset, wr_en=>demux_out4,  data_in=>data_wr, data_out=>mux_in4);
        x5:                 reg16bit  port map(clk=>clk, reset=>reset, wr_en=>demux_out5,  data_in=>data_wr, data_out=>mux_in5);
        x6:                 reg16bit  port map(clk=>clk, reset=>reset, wr_en=>demux_out6,  data_in=>data_wr, data_out=>mux_in6);
        x7:                 reg16bit  port map(clk=>clk, reset=>reset, wr_en=>demux_out7,  data_in=>data_wr, data_out=>mux_in7);
        x8:                 reg16bit  port map(clk=>clk, reset=>reset, wr_en=>demux_out8,  data_in=>data_wr, data_out=>mux_in8);
        x9:                 reg16bit  port map(clk=>clk, reset=>reset, wr_en=>demux_out9,  data_in=>data_wr, data_out=>mux_in9);
end architecture;  
