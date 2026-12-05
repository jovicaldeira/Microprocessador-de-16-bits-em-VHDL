library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ULA_reg_bank is
    port(
        clk                     : in  std_logic;
        reset                   : in  std_logic;

        wr                      : in  std_logic;
        select_load             : in  std_logic;
        select_reg_wr           : in  std_logic;

        ULA_output              : out unsigned(15 downto 0);
        acc_output              : out unsigned(15 downto 0);
        data_r1_output          : out unsigned(15 downto 0);

        op_selector             : in  unsigned(2 downto 0);

        reg_r1                  : in  unsigned(4 downto 0);
        reg_wr                  : in  unsigned(4 downto 0);

        cte                     : in  unsigned(15 downto 0);
        select_cte              : in  unsigned(1 downto 0);

        ram_out                 : in  unsigned(15 downto 0);

        carry,overflow,zero,neg : out std_logic
    );
end entity;

architecture a_ULA_reg_bank of ULA_reg_bank is

    component ULA is
        port(
            input1,input2           : in  unsigned(15 downto 0);
            op_selector             : in  unsigned(2 downto 0);
            output1                 : out unsigned(15 downto 0);
            carry,overflow,zero,neg : out std_logic
        );
    end component;

    component register_bank is
        port(
            clk     : in  std_logic;
            wr_en   : in  std_logic;
            reset   : in  std_logic;

            data_wr : in  unsigned(15 downto 0);
            reg_wr  : in  unsigned(4 downto 0);
            reg_r1  : in  unsigned(4 downto 0);
            data_r1 : out unsigned(15 downto 0)
        );
    end component;

    component reg16bit is
        port(
            clk      : in  std_logic;
            reset    : in  std_logic;
            wr_en    : in  std_logic;
            data_in  : in  unsigned(15 downto 0);
            data_out : out unsigned(15 downto 0)
        );
    end component;

    component demux1x2 is
        port(
            sel         : in  std_logic;
            outp0,outp1 : out std_logic;
            inp         : in  std_logic
        );
    end component;

    component mux2x1 is
        port(
            sel       : in  std_logic;
            inp0,inp1 : in  unsigned(15 downto 0);
            outp      : out unsigned(15 downto 0)
        );
    end component;

    component mux3x1 is
        port(
            sel            : in  unsigned(1 downto 0);
            inp0,inp1,inp2 : in  unsigned(15 downto 0);
            outp           : out unsigned(15 downto 0)
        );
    end component;

    signal data_r1_s      : unsigned(15 downto 0);
    signal data_ula_out : unsigned(15 downto 0);
    signal demux_out0   : std_logic;
    signal demux_out1   : std_logic;

    signal acc_out,acc_in : unsigned(15 downto 0);
    signal data_reg_wr    : unsigned(15 downto 0);

begin
    ULA1: ULA port map(
        input1      => acc_out,
        input2      => data_r1_s,
        op_selector => op_selector,
        output1     => data_ula_out,
        carry       => carry,
        neg         => neg,
        overflow    => overflow,
        zero        => zero
    );

    register_bank1: register_bank port map(
        reg_r1  => reg_r1,
        clk     => clk,
        reset   => reset,
        wr_en   => demux_out0,
        data_wr => data_reg_wr,
        reg_wr  => reg_wr,
        data_r1 => data_r1_s
    );

    acc: reg16bit port map(
        clk      => clk,
        reset    => reset,
        wr_en    => demux_out1,
        data_in  => acc_in,
        data_out => acc_out
    );

    mux_cte: mux3x1 port map(
        outp => acc_in,
        inp0 => cte,
        inp1 => data_ula_out,
        inp2 => ram_out,
        sel  => select_cte
    );

    mux_reg_wr: mux2x1 port map(
        outp => data_reg_wr,
        inp0 => acc_out,
        inp1 => acc_in,
        sel  => select_reg_wr
    );

    demux_load: demux1x2 port map(
        sel   => select_load,
        inp   => wr,
        outp0 => demux_out0,
        outp1 => demux_out1
    );

    data_r1_output <= data_r1_s;
    acc_output     <= acc_out;
    ULA_output     <= data_ula_out;
end architecture;