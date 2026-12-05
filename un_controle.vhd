library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity un_controle is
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
end entity;

architecture a_un_controle of un_controle is
    component maq_estados is
        port(
            clk      : in  std_logic;
            rst      : in  std_logic;
            estado   : out unsigned(1 downto 0)
        );
    end component;

    signal estado_s      : unsigned(1 downto 0);
    signal opcode_s      : unsigned(3 downto 0);
    signal jump_en_s     : std_logic;
    signal branch_en_s   : std_logic;
    signal end_destino_s : unsigned(6 downto 0);
begin
    fsm: maq_estados port map(
        clk      => clk,
        rst      => rst,
        estado   => estado_s
    );

    estado_o <= estado_s;

    opcode_s      <= instruction(17 downto 14);
    end_destino_s <= instruction(13 downto 7);

    ir_wr_en_o <= '1' when estado_s = "00" else '0';

    -- JMP, BLS e BCC (complemento de 2 de 7 bits em modulo 128)
    jump_en_s   <= '1' when opcode_s = "1111" else '0';

    branch_en_s <= '1' when opcode_s = "0110" and (flag_c_i = '1' or flag_z_i = '1') else
                   '1' when opcode_s = "0111" and (flag_c_i = '0') else
                   '0';

    pc_wr_en_o  <= '1' when estado_s = "10" else '0';
    pc_in_o     <= end_destino_s            when jump_en_s = '1' else
                   pc_out_i + end_destino_s when branch_en_s = '1' else
                   pc_out_i + 1;
    ---------------------------------------

    -- FLAGS
    flag_wr_en_o <= '1' when estado_s = "10" and (opcode_s = "0010" or opcode_s = "0011" or opcode_s = "0100") else
                    '0';
    ---------------------------------------

    -- MOV usa bits 8..4 como fonte; demais (ADD, SUB, CMPR, LW, SW) usam bits 13..9
    reg_bank_in <= instruction(8 downto 4) when opcode_s = "0101" else
                   instruction(13 downto 9);

    reg_bank_wr <= instruction(13 downto 9);

    op_select <= "000" when opcode_s = "0010" else 
                 "001" when opcode_s = "0011" else 
                 "010" when opcode_s = "0100" else 
                 "100" when opcode_s = "0101" else
                 "000";

    select_cte <= "01" when (opcode_s = "0010" or opcode_s = "0011" or opcode_s = "0100" or opcode_s = "0101") else
                  "10" when (opcode_s = "1100" or opcode_s = "1101") else
                  "00"; 
    ---------------------------------------

    -- LD
    cte <= "0000000" & instruction(8 downto 0) when instruction(8) = '0' and opcode_s = "0001" else
           "1111111" & instruction(8 downto 0) when instruction(8) = '1' and opcode_s = "0001" else
           "0000000000000000";  
    ---------------------------------------

    -- LW 1100 e SW 1101 ram 
    ram_wr_en_o <= '1' when (estado_s = "10" and opcode_s = "1101") else '0';
    ram_op      <= '1' when (opcode_s = "1100" or opcode_s = "1101") else '0';
    ---------------------------------------

    -- Reg_wr no Banco de Registradores / Acumulador
    select_reg_wr <= '1' when opcode_s = "0001" else
                     '1' when opcode_s = "0101" and instruction(8 downto 4) /= "11111" else
                     '1' when opcode_s = "1100" else
                     '0';

    select_load <= '1' when opcode_s = "0010" or opcode_s = "0011" else
                   '1' when opcode_s = "0001" and instruction(13 downto 9) = "11111" else
                   '1' when opcode_s = "0101" and instruction(13 downto 9) = "11111" else
                   '1' when opcode_s = "1100" and instruction(13 downto 9) = "11111" else
                   '0';

    wr <= '1' when estado_s = "10" and (opcode_s = "0010" or opcode_s = "0011" or opcode_s = "0001" or opcode_s = "0101" or opcode_s = "1100") else
          '0';
    --------------------------------------

    -- Exceptions
    opcode_exception <= '1' when (estado_s = "10") and (
                opcode_s /= "0000" and
                opcode_s /= "0001" and
                opcode_s /= "0010" and
                opcode_s /= "0011" and
                opcode_s /= "0100" and
                opcode_s /= "0101" and
                opcode_s /= "0110" and
                opcode_s /= "0111" and
                opcode_s /= "1100" and
                opcode_s /= "1101" and
                opcode_s /= "1111") else '0';           
        

end architecture;
