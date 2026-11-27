library ieee;
use ieee.std_logic_1164.all;
entity decode_3to8 is
port(a: in std_logic_vector(2 downto 0);
                    y3: out std_logic_vector(7 downto 0));
end decode_3to8;
architecture rtl of decode_3to8 is
 signal indata :std_logic_vector(2 downto 0);
 begin
	 process(a)
	 begin
	 case a is
	 when "000"=>y3<="00000001";
	 when "001"=>y3<="00000010";
	 when "010"=>y3<="00000100";
	 when "011"=>y3<="00001000";
	 when "100"=>y3<="00010000";
	 when "101"=>y3<="00100000";
	 when "110"=>y3<="01000000";
	 when "111"=>y3<="10000000";
	 when others=>y3<="XXXXXXXX";
	 end case;
	end process;
  end rtl;
  