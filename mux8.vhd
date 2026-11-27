LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
ENTITY mux8 IS
	PORT(d0,d1,d2,d3,d4,d5,d6,d7:IN STD_LOGIC_VECTOR(0 TO 7);
		  a:IN STD_LOGIC_VECTOR(2 DOWNTO 0);
		  y:OUT STD_LOGIC_vector(3 downto 0));
END mux8;
ARCHITECTURE beh OF mux8 IS
BEGIN
	PROCESS(d0,d1,d2,d3,d4,d5,d6,d7,a)
	BEGIN
		CASE a IS
			WHEN "000" =>y<=d0;
			WHEN "001" =>y<=d1;
			WHEN "010" =>y<=d2;
			WHEN "011" =>y<=d3;
			WHEN "100" =>y<=d4;
			WHEN "101" =>y<=d5;
			WHEN "110" =>y<=d6;
			WHEN "111" =>y<=d7;
			WHEN OTHERS =>y<="XXX";
END CASE;
END PROCESS;
END beh;
