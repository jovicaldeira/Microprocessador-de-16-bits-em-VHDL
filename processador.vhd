library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity processador is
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
end entity;

architecture a_processador of processador is
    component pc is
        port(
            clk      : in  std_logic;
            rst      : in  std_logic;
            wr_en    : in  std_logic;
            data_in  : in  unsigned(6 downto 0);
            data_out : out unsigned(6 downto 0)
        );
    end component;

    component rom is
        port(
            endereco : in  unsigned(6 downto 0);
            dado     : out unsigned(17 downto 0)
        );
    end component;

    component reg18bit is
        port(
            clk      : in  std_logic;
            reset    : in  std_logic;
            wr_en    : in  std_logic;
            data_in  : in  unsigned(17 downto 0);
            data_out : out unsigned(17 downto 0)
        );
    end component;

    component reg_flags is
        port(
            clk      : in  std_logic;
            reset    : in  std_logic;
            wr_en    : in  std_logic;
            c_in     : in  std_logic;
            z_in     : in  std_logic;
            c_out    : out std_logic;
            z_out    : out std_logic
        );
    end component;

    component un_controle is
        port(
            clk           : in  std_logic;
            rst           : in  std_logic;
            instruction   : in  unsigned(17 downto 0);
            pc_out_i      : in  unsigned(6 downto 0);
            pc_in_o       : out unsigned(6 downto 0);
            pc_wr_en_o    : out std_logic;
            ir_wr_en_o    : out std_logic;
            estado_o      : out unsigned(1 downto 0);
            reg_bank_in   : out unsigned(4 downto 0);
            reg_bank_wr   : out unsigned(4 downto 0);
            wr            : out std_logic;
            op_select     : out unsigned(2 downto 0);
            select_load   : out std_logic;
            select_reg_wr : out std_logic;
            select_cte    : out unsigned(1 downto 0);
            flag_c_i      : in  std_logic;
            flag_z_i      : in  std_logic;
            flag_wr_en_o  : out std_logic;
            ram_wr_en_o   : out std_logic;
            ram_op        : out std_logic;
            opcode_exception     : out std_logic;
            cte           : out unsigned(15 downto 0)
        );
    end component;

    component ULA_reg_bank is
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
    end component;

    component ram is
        port(
            clk      : in  std_logic;
            endereco : in  unsigned(6 downto 0);
            wr_en    : in  std_logic;
            dado_in  : in  unsigned(15 downto 0);
            dado_out : out unsigned(15 downto 0)
        );
    end component;

    signal pc_in_s         : unsigned(6 downto 0);
    signal pc_out_s        : unsigned(6 downto 0);
    signal pc_wr_en_s      : std_logic;
    signal ir_wr_en_s      : std_logic;
    signal rom_dado_s      : unsigned(17 downto 0);
    signal instr_s         : unsigned(17 downto 0);
    signal reg_bank_in_s   : unsigned(4 downto 0);
    signal reg_bank_wr_s   : unsigned(4 downto 0);
    signal wr_s            : std_logic;
    signal op_select_s     : unsigned(2 downto 0);
    signal select_load_s   : std_logic;
    signal select_reg_wr_s : std_logic;
    signal select_cte_s    : unsigned(1 downto 0);
    signal cte_s           : unsigned(15 downto 0);
    signal carry_s, overflow_s, zero_s, neg_s : std_logic;
    signal flag_wr_en_s    : std_logic;
    signal flag_c_s        : std_logic;
    signal flag_z_s        : std_logic;
    signal ram_out_s       : unsigned(15 downto 0);
    signal ram_adress_s    : unsigned(6 downto 0);
    signal ram_wr_en_s     : std_logic;
    signal ram_op_s        : std_logic;
    signal dado_in_s       : unsigned(15 downto 0);
    signal data_r1_s       : unsigned(15 downto 0);
    signal acc_out_s       : unsigned(15 downto 0);
    signal ula_out_s       : unsigned(15 downto 0);
    signal opcode_exception_s     : std_logic;
begin
    prog_counter: pc port map(
        clk      => clk,
        rst      => rst,
        wr_en    => pc_wr_en_s,
        data_in  => pc_in_s,
        data_out => pc_out_s
    );

    memoria_rom: rom port map(
        endereco => pc_out_s,
        dado     => rom_dado_s
    );

    reg_instr: reg18bit port map(
        clk      => clk,
        reset    => rst,
        wr_en    => ir_wr_en_s,
        data_in  => rom_dado_s,
        data_out => instr_s
    );

    banco_flags: reg_flags port map(
        clk      => clk,
        reset    => rst,
        wr_en    => flag_wr_en_s,
        c_in     => carry_s,
        z_in     => zero_s,
        c_out    => flag_c_s,
        z_out    => flag_z_s
    );

    controle: un_controle port map(
        clk           => clk,
        rst           => rst,
        instruction   => instr_s,
        pc_out_i      => pc_out_s,
        pc_in_o       => pc_in_s,
        pc_wr_en_o    => pc_wr_en_s,
        ir_wr_en_o    => ir_wr_en_s,
        estado_o      => estado_o,
        reg_bank_in   => reg_bank_in_s,
        reg_bank_wr   => reg_bank_wr_s,
        wr            => wr_s,
        op_select     => op_select_s,
        select_load   => select_load_s,
        select_reg_wr => select_reg_wr_s,
        select_cte    => select_cte_s,
        flag_c_i      => flag_c_s,
        flag_z_i      => flag_z_s,
        flag_wr_en_o  => flag_wr_en_s,
        ram_wr_en_o   => ram_wr_en_s,
        ram_op        => ram_op_s,
        opcode_exception     => opcode_exception_s,
        cte           => cte_s
    );

    Ula_Reg: ULA_reg_bank port map(
        clk            => clk,
        reset          => rst,
        wr             => wr_s,
        select_load    => select_load_s,
        select_reg_wr  => select_reg_wr_s,
        ULA_output     => ula_out_s,
        acc_output     => acc_out_s,
        data_r1_output => data_r1_s,
        op_selector    => op_select_s,
        reg_r1         => reg_bank_in_s,
        reg_wr         => reg_bank_wr_s,
        cte            => cte_s,
        select_cte     => select_cte_s,
        carry          => carry_s,
        overflow       => overflow_s,
        ram_out        => ram_out_s,
        zero           => zero_s,
        neg            => neg_s
    );

    ram_adress_s <= data_r1_s(6 downto 0);

    address_exception_o <= '1' when (ram_op_s = '1' and data_r1_s(15 downto 7) /= "000000000") else '0';
    
    dado_in_s    <= acc_out_s when ram_op_s = '1' else (others => '0');

    ram_inst: ram port map(
        clk      => clk,
        endereco => ram_adress_s,
        wr_en    => ram_wr_en_s,
        dado_in  => dado_in_s,
        dado_out => ram_out_s
    );

    ula_out_o   <= ula_out_s;
    pc_o        <= pc_out_s;
    instr_o     <= instr_s;
    opcode_exception_o <= opcode_exception_s;
end architecture;
