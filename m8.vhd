Library ieee;
Use ieee.std_logic_1164.all;
Use ieee.std_logic_unsigned.all;
Use ieee.std_logic_arith;
 
Entity m8 is
  port(en,clr,clk:in std_logic;
         q:out std_logic_vector(2 downto 0)
       );
end m8;
 
 
architecture s_m8 of m8 is
signal qcl:std_logic_vector(2 downto 0);
begin 
   process(en,clr,clk)
        if(clr='0')then
          qcl<="000";
        else if(clk'event and clk='1')then
          if(en='1')then
            if(qcl="111")then
               qcl<="000";
            else
               qcl<=qcl+'1';
            end if;
          end if;
        end if;
      q<=qcl;
   end process;
end s_m8;
