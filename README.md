# Microprocessador 16 bits em VHDL

Implementação de um microprocessador multiciclo com instruções de 18 bits e barramento de dados de 16 bits, desenvolvido em VHDL e validado via simulação com **GHDL** e **GTKWave**.

## Principais recursos
- **Conjunto de instruções:** `NOP`, `LD`, `ADD`, `SUB`, `CMPR`, `MOV`, `BLS`, `BCC`, `LW`, `SW` e `JMP`.
- **Arquitetura:** Unidade de Controle (FSM), ULA com flags de Carry (`C`) e Zero (`Z`), Acumulador, Banco de Registradores, ROM e RAM de 128 posições.
- **Tratamento de exceções:** detecção em hardware de opcode inválido (`opcode_exception_o`) e endereço de RAM fora dos limites (`address_exception_o`).
- **Validação:** suíte de testes de instruções/exceções e execução completa do **Crivo de Eratóstenes** na ROM.
