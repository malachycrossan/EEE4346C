
library IEEE;

use IEEE.std_logic_1164.all;

package CONV_PACK_top is

-- define any necessary types
type VHDLOUT_TYPE is array (4 downto 0) of std_logic;
type VHDLOUT_TYPE_2 is array (5 downto 0) of std_logic;

end CONV_PACK_top;

library IEEE;

use IEEE.std_logic_1164.all;

use work.CONV_PACK_top.all;

entity top is

   port( CK, rst, test_si, test_se : in std_logic;  in_port : in VHDLOUT_TYPE;  
         test_so, CK_out : out std_logic;  out_port : out VHDLOUT_TYPE_2);

end top;

architecture SYN_verilog of top is

   component AND2X1
      port( IN1, IN2 : in std_logic;  Q : out std_logic);
   end component;
   
   component OR2X1
      port( IN1, IN2 : in std_logic;  Q : out std_logic);
   end component;
   
   component XOR2X1
      port( IN1, IN2 : in std_logic;  Q : out std_logic);
   end component;
   
   component INVX0
      port( INP : in std_logic;  ZN : out std_logic);
   end component;
	
	
	component s9234
      port(  CK, rst, g102, g22, g23, g301, g306, g310, g314, g319, g32, g36, g37,
             g38, g39, g40, g41, g42, g44, g45, g46, g47, g557, g558, g559, g560,
             g561, g562, g563, g564, g567, g639, g702, g705, g89, g94, g98,
             test_si, test_se: in std_logic;
             g1290, g1293, g2584, g3222, g3600, g4098, g4099, g4100, g4101, g4102,
             g4103, g4104, g4105, g4106, g4107, g4108, g4109, g4110, g4112, g4121,
             g4307, g4321, g4422, g4809, g5137, g5468, g5469, g5692, g6282, g6284,
             g6360, g6362, g6364, g6366, g6368, g6370, g6372, g6374, g6728,
             test_so : out std_logic);
   end component;
	
   
   signal CK_port, rst_port, test_si_port, test_se_port, in_4_port, in_3_port, in_2_port,
      in_1_port, in_0_port, test_so_port, g102, g1290, g1293, g23, g2584, g306,
      g314, g319, g3222, g36, g3600, g38, g40, g4098, g4099, g41, g4100, g4101,
      g4102, g4103, g4104, g4105, g4106, g4107, g4108, g4109, g4110, g4112, 
      g4121, g4307, g4321, g44, g4422, g46, g4809, g5137, g5468, g5469, g557, 
      g558, g560, g562, g564, g567, g5692, g6282, g6284, g6360, g6362, g6364, 
      g6366, g6368, g6370, g6372, g6374, g6728, g702, g89, g98, N0, N1, N2, N3,
      N4, N5, N6, N7, N8, N9, N10, N11, N12, N13, N14, N15, N16, N17, N18, N19,
      N20, N21, N22: std_logic;

begin
   CK_port <= CK;
	CK_out <= CK;
   rst_port<=rst;
   test_si_port <= test_si;
   test_se_port <= test_se;
   ( in_4_port, in_3_port, in_2_port, in_1_port, in_0_port ) <= in_port;
   test_so <= test_so_port;
	
	
   
   u1 : s9234 port map( CK => CK_port, rst=>rst_port, g102 => g102, g1290 => g1290,g1293 => g1293, g22
                           => in_0_port, g23 => g23, g2584 => g2584, g301 => 
                           in_0_port, g306 => g306, g310 => in_0_port, g314 => g314
                           , g319 => g319, g32 => in_1_port, g3222 => g3222, g36 
                           => g36, g3600 => g3600, g37 => in_1_port, g38 => g38, 
                           g39 => in_1_port, g40 => g40, g4098 => g4098, g4099 => 
                           g4099, g41 => g41, g4100 => g4100, g4101 => g4101, g4102 
                           => g4102, g4103 => g4103, g4104 => g4104, g4105 => g4105, 
                           g4106 => g4106, g4107 => g4107, g4108 => g4108, g4109 => 
                           g4109, g4110 => g4110, g4112 => g4112, g4121 => g4121, g42
                           => in_2_port, g4307 => g4307, g4321 => g4321, g44 => g44
                           , g4422 => g4422, g45 => in_2_port, g46 => g46, g47 =>
                           in_2_port, g4809 => g4809, g5137 => g5137, g5468 => g5468,
                           g5469 => g5469, g557 => g557, g558 => g558, g559 => 
                           in_3_port, g560 => g560, g561 => in_3_port, g562 => 
                           g562, g563 => in_3_port, g564 => g564, g567 => g567, 
                           g5692 => g5692, g6282 => g6282, g6284 => g6284, g6360 => 
                           g6360, g6362 => g6362, g6364 => g6364, g6366 => g6366, g6368
                           => g6368, g6370 => g6370, g6372 => g6372, g6374 => g6374, 
                           g639 => in_4_port, g6728 => g6728, g702 => g702, g705 => 
                           in_4_port, g89 => g89, g94 => in_4_port, g98 => g98,
                           test_si => test_si_port, test_so => test_so_port, test_se => 
                           test_se_port);
--   I_0 : GTECH_NOT port map( A => in_0_port, Z => g102);
   I_0 : INVX0 port map( INP => in_0_port, ZN => g102);
   I_1 : INVX0 port map( INP => in_0_port, ZN => g23);
   I_2 : INVX0 port map( INP => in_0_port, ZN => g306);
   I_3 : INVX0 port map( INP => in_1_port, ZN => g314);
   I_4 : INVX0 port map( INP => in_1_port, ZN => g319);
   I_5 : INVX0 port map( INP => in_1_port, ZN => g36);
   I_6 : INVX0 port map( INP => in_1_port, ZN => g38);
   I_7 : INVX0 port map( INP => in_1_port, ZN => g40);
   I_8 : INVX0 port map( INP => in_2_port, ZN => g41);
   I_9 : INVX0 port map( INP => in_2_port, ZN => g44);
   I_10 : INVX0 port map( INP => in_2_port, ZN => g46);
   I_11 : INVX0 port map( INP => in_2_port, ZN => g557);
   I_12 : INVX0 port map( INP => in_3_port, ZN => g558);
   I_13 : INVX0 port map( INP => in_3_port, ZN => g560);
   I_14 : INVX0 port map( INP => in_3_port, ZN => g562);
   I_15 : INVX0 port map( INP => in_3_port, ZN => g564);
   I_16 : INVX0 port map( INP => in_4_port, ZN => g567);
   I_17 : INVX0 port map( INP => in_4_port, ZN => g702);
   I_18 : INVX0 port map( INP => in_4_port, ZN => g89);
   I_19 : INVX0 port map( INP => in_4_port, ZN => g98);
   C53 : XOR2X1 port map( IN1 => g1290, IN2 => N2, Q => out_port(0));
   C54 : OR2X1 port map( IN1 => N0, IN2 => g3222, Q => N2);
   C55 : AND2X1 port map( IN1=> g1293, IN2=> g2584, Q => N0);
   --C56 : AND2X1 port map( IN1=> g3222,IN2 => g3600, Q => N1);            --g3600
   C57 : XOR2X1 port map( IN1 => g4098, IN2 => N5, Q=> out_port(1));
   C58 : OR2X1 port map( IN1 => N3, IN2 => N4, Q=> N5);
   C59 : AND2X1 port map(IN1 => g4099,IN2 => g4100, Q=> N3);
   C60 : AND2X1 port map( IN1=> g4101,IN2 => g4102, Q=> N4);
   C61 : XOR2X1 port map( IN1 => g4103, IN2 => N8, Q => out_port(2));
   C62 : OR2X1 port map( IN1 => N6, IN2 => N7, Q => N8);
   C63 : AND2X1 port map(IN1 => g4104, IN2=> g4105, Q=> N6);
   C64 : AND2X1 port map(IN1 => g4106, IN2=> g4107, Q=> N7);
   C65 : XOR2X1 port map( IN1 => g4108, IN2 => N11, Q => out_port(3));
   C66 : OR2X1 port map( IN1 => N9, IN2 => N10, Q => N11);
   C67 : AND2X1 port map( IN1=> g4109,IN2 => g4110, Q=> N9);
   C68 : AND2X1 port map(IN1 => g4112, IN2=> g4121, Q=> N10);
   --C69 : XOR2X1 port map( IN1 => g4307, IN2 => N14, Q => out_port(4));   --g4307
   --C70 : OR2X1 port map( IN1 => N12, IN2 => N13, Q => N14);
   --C71 : AND2X1 port map( IN1=> g4321,IN2 => g4422, Q=> N12);            --g4321
   --C72 : AND2X1 port map(IN1 => g4809, IN2=> g5137, Q=> N13);            --g4809  --g5137
	--C70 : OR2X1 port map( IN1 => g4422, IN2 => g4422, Q => out_port(4));
	
   C73 : XOR2X1 port map(IN1 => N16, IN2=> N18, Q=> out_port(4));
   --C74 : XOR2X1 port map(IN1 => g6372, IN2=> g5468, Q=> N15);            --g5468
   C75 : OR2X1 port map(IN1 => g6370, IN2=> N17, Q=> N18);
   C76 : AND2X1 port map(IN1 => g4422,IN2 => g6372, Q=> N16);            --g5469
   C77 : AND2X1 port map( IN1=> g6282, IN2=> g6284, Q=> N17);
   C78 : XOR2X1 port map( IN1=> N19, IN2=> N22,Q=> out_port(5));
   C79 : XOR2X1 port map(IN1 => g6374, IN2=> g6360, Q=> N19);
   C80 : OR2X1 port map( IN1=> N20, IN2=> N21, Q=> N22);
   C81 : AND2X1 port map( IN1=> g6362, IN2=> g6364,Q => N20);
   C82 : AND2X1 port map(IN1=> g6366, IN2=> g6368, Q=> N21);
	
end SYN_verilog;
