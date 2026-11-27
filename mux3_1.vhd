LIBRARY IEEE;  
USE IEEE.STD_LOGIC_1164.ALL;  
  
ENTITY mux3_1 IS  
    PORT(  
        d0, d1, d2: IN STD_LOGIC_VECTOR(7 DOWNTO 0);  
        s: IN STD_LOGIC_VECTOR(1 DOWNTO 0);  
        o: OUT STD_LOGIC_VECTOR(7 DOWNTO 0)  
    );  
END mux3_1;  
  
ARCHITECTURE beh OF mux3_1 IS  
BEGIN  
    PROCESS(d0, d1, d2, s)  
    BEGIN  
        
        CASE s IS  
            WHEN "00" => o <= d0; 
            WHEN "01" => o <= d1;  
            WHEN "10" => o <= d2;  
            WHEN OTHERS => o <= (OTHERS => 'X'); 
        END CASE;  
    END PROCESS;  
END beh;