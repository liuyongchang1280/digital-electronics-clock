library ieee;
use ieee.std_logic_1164.all;
entity decode4_7 is
port(b: in std_logic_vector(3 downto 0);
                    y2: out std_logic_vector(7 downto 0));
end decode4_7;
architecture rtl of decode4_7 is
 signal indata :std_logic_vector(3 downto 0);
 begin
	 process(b)
	 begin
	 case b is
	 when "0000"=>y2<="00111111";
	 when "0001"=>y2<="00000110";
	 when "0010"=>y2<="01011011";
	 when "0011"=>y2<="01001111";
	 when "0100"=>y2<="01100110";
	 when "0101"=>y2<="01101101";
	 when "0110"=>y2<="01111101";
	 when "0111"=>y2<="00000111";
	 when "1000"=>y2<="01111111";
	 when "1001"=>y2<="01101111";
    when "1010"=>y2<="01000000";	 
	 when others=>y2<="XXXXXXXX";
	 end case;
	end process;
  end rtl;
  