LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;

-- 100计时器

entity count_100 is
	port(
		clk, rst, en: in std_logic;				
		q6, q7: buffer std_logic_vector(3 downto 0); 
		cout: out std_logic
	);
end count_100;

architecture a of count_100 is
	signal m_clk: std_logic;
	signal num6, num7: std_logic_vector(3 downto 0);
begin
	cout <= '1' when (num6 = "1001" and num7 = "1001" and en = '1') else '0';
	process (rst, clk)
	begin
		m_clk <= clk;
		if (rst = '0') then
			num6 <= "0000";
			num7 <= "0000";
		elsif (m_clk'event and m_clk = '0') then
			if (en = '1') then
				if (num6 = "1001") then
					num6 <= "0000";
					if (num7 = "1001") then
						num7 <= "0000";
					else
						num7 <= num7 + 1;
					end if;
				else
					num6 <= num6 + 1;
				end if;
			end if;
		end if;
	end process;
	q6 <= num6;
	q7 <= num7;
end a;
