library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity processador_tb is
end entity;

architecture a_processador_tb of processador_tb is
    component processador is
        port(
            clk         : in  std_logic;
            rst         : in  std_logic;
            pc_o        : out unsigned(6 downto 0);
            instr_o     : out unsigned(17 downto 0);
            estado_o    : out unsigned(1 downto 0);
            ula_out_o   : out unsigned(15 downto 0);
            opcode_exception_o  : out std_logic;
            address_exception_o : out std_logic
        );
    end component;

    signal clk         : std_logic := '0';
    signal rst         : std_logic := '1';
    signal fim         : std_logic := '0';
    signal pc_o        : unsigned(6 downto 0);
    signal instr_o     : unsigned(17 downto 0);
    signal estado_o    : unsigned(1 downto 0);
    signal ula_out_o   : unsigned(15 downto 0);
    signal opcode_exception_o : std_logic;
    signal address_exception_o : std_logic;
begin
    meu_proc: processador port map(
        clk         => clk,
        rst         => rst,
        pc_o        => pc_o,
        instr_o     => instr_o,
        estado_o    => estado_o,
        ula_out_o   => ula_out_o,
        opcode_exception_o  => opcode_exception_o,
        address_exception_o => address_exception_o
    );

    process
    begin
        rst <= '1';
        wait for 25 ns;
        rst <= '0';
        wait for 60000 ns;
        fim <= '1';
        wait;
    end process;

    process
    begin
        clk <= '0';
        wait for 10 ns;
        clk <= '1';
        wait for 10 ns;
        if fim = '1' then
            wait;
        end if;
    end process;
end architecture;
