library IEEE;  
use IEEE.STD_LOGIC_1164.ALL;  
use IEEE.NUMERIC_STD.ALL;  
  
entity modulo_8_counter is  
port (  
    clk : in std_logic;  
    c_out : out std_logic_vector (2 downto 0)  
);  
end modulo_8_counter;  
  
architecture Behavioral of modulo_8_counter is  
    signal iq : unsigned (2 downto 0);
begin  
    process (clk)  
    begin  
        if rising_edge(clk) then
            if iq = 7 then  
                iq <= (others => '0'); 
            else  
                iq <= iq + 1;  
            end if;  
        end if;  
    end process;  
  
    c_out <= std_logic_vector(iq);  
end Behavioral;