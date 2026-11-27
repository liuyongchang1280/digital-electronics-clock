LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
ENTITY mux8_1 IS
	PORT(d0,d1,d2,d3,d4,d5,d6,d7:IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		  a:IN STD_LOGIC_VECTOR(2 DOWNTO 0);
		  y1:OUT STD_LOGIC_vector(3 downto 0));
END mux8_1;
ARCHITECTURE beh OF mux8_1 IS
BEGIN
	PROCESS(d0,d1,d2,d3,d4,d5,d6,d7,a)
	BEGIN
		CASE a IS
			WHEN "000" =>y1<=d0;
			WHEN "001" =>y1<=d1;
			WHEN "010" =>y1<=d2;
			WHEN "011" =>y1<=d3;
			WHEN "100" =>y1<=d4;
			WHEN "101" =>y1<=d5;
			WHEN "110" =>y1<=d6;
			WHEN "111" =>y1<=d7;
			WHEN OTHERS =>y1<="XXXX";
END CASE;
END PROCESS;
END beh;
