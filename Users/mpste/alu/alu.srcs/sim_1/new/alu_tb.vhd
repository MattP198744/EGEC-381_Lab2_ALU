library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.all;

entity alu_tb is
end alu_tb;

architecture stimulus of alu_tb is
    component alu
        Port( op0 : in STD_LOGIC_VECTOR (3 downto 0);
              op1 : in STD_LOGIC_VECTOR (3 downto 0);
              opcode : in STD_LOGIC_VECTOR (2 downto 0);
              rs0 : out STD_LOGIC_VECTOR (3 downto 0);
              rs1 : out STD_LOGIC_VECTOR (3 downto 0));
end component;

constant PERIOD: time := 100 ns;

signal op0: STD_LOGIC_VECTOR(3 downto 0);
signal op1: STD_LOGIC_VECTOR(3 downto 0);
signal opcode: STD_LOGIC_VECTOR (2 downto 0);
signal rs0: STD_LOGIC_VECTOR(3 downto 0);
signal rs1: STD_LOGIC_VECTOR(3 downto 0);
signal done: boolean := false;

begin

    DUT: ALU port map (
        op0 => op0,
        op1 => op1,
        opcode => opcode,
        rs0 => rs0,
        rs1 => rs1
        );
        
STIMULUS1:process
begin
    op0 <= "0101";
    op1 <= "0010";
    opcode <= "000";
    wait for PERIOD;
    
    op0 <= "0110";
    op1 <= "1011";
    opcode <= "000";
    wait for PERIOD;
    
    op0 <= "1001";
    op1 <= "0111";
    opcode <= "010";
    wait for PERIOD;
    
    op0 <= "1010";
    op1 <= "1110";
    opcode <= "010";
    wait for PERIOD;
    
    op0 <= "1011";
    op1 <= "1110";
    opcode <= "001";
    wait for PERIOD;
    
    op0 <= "1101";
    op1 <= "1100";
    opcode <= "011";
    wait for PERIOD;
    
    op0 <= "0110";
    op1 <= "0110";
    opcode <= "100";
    wait for PERIOD;
    
    op0 <= "0101";
    op1 <= "0010";
    opcode <= "101";
    wait for PERIOD;
    
    op0 <= "0110";
    op1 <= "1101";
    opcode <= "110";
    wait for PERIOD;
    
    op0 <= "0110";
    op1 <= "1101";
    opcode <= "111";
    wait for PERIOD;
    
    done <= true;
    wait;
    end process;
end stimulus;