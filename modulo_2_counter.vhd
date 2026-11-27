library IEEE;  
use IEEE.STD_LOGIC_1164.ALL;  
use IEEE.NUMERIC_STD.ALL;  
  
entity modulo_2_counter is  
port (  
    n : in std_logic;  
    c_out : out std_logic
);  
end modulo_2_counter;  
  
architecture Behavioral of modulo_2_counter is  
    signal iq : unsigned (0 downto 0);
begin  
    process (n)  
    begin  
        if rising_edge(n) then
            if iq = 1 then  
                iq <= (others => '0'); 
            else  
                iq <= iq + 1;  
            end if;  
        end if;  
    end process;  
  
    c_out <= iq(0);  
end Behavioral;