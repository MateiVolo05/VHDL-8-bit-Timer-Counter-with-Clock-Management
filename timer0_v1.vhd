library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.std_logic_unsigned.all; 
--xc7a35tcpg236-1

entity timer0 is
	port
		(
		en : in std_logic;
		res : in std_logic;
		clk_in  : in  std_logic;
		clk_ext : in std_logic;
		sel_clk : in std_logic;
		Data_init : in std_logic_vector(7 downto 0);
		timer_out : out std_logic_vector(7 downto  0);
		tmrif : out std_logic
		);
end timer0;

architecture Behavioral of timer0 is
signal a : std_logic_vector(7 downto 0);
signal clk_in_div : std_logic;
signal CLK : std_logic;
begin
	process(clk_in)
    		variable  n : integer range 0 to 1000000000;
	begin
		if clk_in'event and clk_in='1' then
			if n < 100000000 then
				n := n+1;
			else
				n := 0; 
			end if;
		
			if n <= 50000000 then
				clk_in_div<='1';
			else
				clk_in_div<='0';
			end if;
		end if;
	end process;
	CLK<=(clk_in_div and not(sel_clk)) or (clk_ext and sel_clk);
	process(CLK, en, res, Data_init)
	begin
	   if res='1' then
	       a<=(others=>'0');
	       tmrif<='0';
	   elsif en='1' then
	       a<=Data_init;
	   elsif (CLK'event and CLK='1') then
	       a<=a+1;
	       if a="11111111" then
	           tmrif<='1';
	       end if;
	   end if;
	   end process;
	   timer_out<=a;
end Behavioral;