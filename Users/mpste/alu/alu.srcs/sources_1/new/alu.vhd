library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu is
    Port ( op0 : in STD_LOGIC_VECTOR (3 downto 0);
           op1 : in STD_LOGIC_VECTOR (3 downto 0);
           opcode : in STD_LOGIC_VECTOR (2 downto 0);
           rs0 : out STD_LOGIC_VECTOR (3 downto 0);
           rs1 : out STD_LOGIC_VECTOR (3 downto 0));
end alu;

architecture Behavioral of alu is
begin
    process(op0, op1, opcode)
        variable signed_op0 : signed(3 downto 0);
        variable signed_op1 : signed(3 downto 0);
        variable abs_rs0 : signed(4 downto 0);
        variable product : signed(7 downto 0);
        variable mod_rs0 : signed(3 downto 0);
        variable div_rs1 : signed(3 downto 0);
    begin
    signed_op0 := signed(op0);
    signed_op1 := signed(op1);
        case opcode is
            when "000" =>
                rs0 <= std_logic_vector(signed_op0 + signed_op1);
                rs1 <= (others => '0');
            when "001" =>
                abs_rs0 := resize(signed_op0, 5) + resize(signed_op1, 5);
                rs0 <= std_logic_vector(resize(abs(abs_rs0), 4));
                rs1 <= (others => '0');
            when "010" =>
                rs0 <= std_logic_vector(signed_op0 - signed_op1);
                rs1 <= (others => '0');
            when "011" =>
                abs_rs0 := resize(signed_op0, 5) - resize(signed_op1, 5);
                rs0 <= std_logic_vector(resize(abs(abs_rs0), 4));
                rs1 <= (others => '0');
            when "100" =>
                product := signed_op0 * signed_op1;
                rs0 <= std_logic_vector(product(7 downto 4));
                rs1 <= std_logic_vector(product(3 downto 0));
            when "101" =>
                if signed_op1 /= 0 then
                    mod_rs0 := signed_op0 mod signed_op1;
                    div_rs1 := signed_op0 / signed_op1;
                else
                    mod_rs0 := (others => '0');
                    div_rs1 := (others => '0');
                end if;
                rs0 <= std_logic_vector(mod_rs0);
                rs1 <= std_logic_vector(div_rs1);
             when "110" =>
                rs0 <= std_logic_vector(shift_left(signed_op0, 1));
                rs1 <= (others => '0');
             when "111" =>
                rs0 <= std_logic_vector(shift_right(signed_op0, 1));
                rs1 <= (others => '0');
             when others =>
                null;
        end case;
    end process;
end Behavioral;