--//*************************************************************************
--// Project Name: Alpha V1.1                                               *
--// Author: Vikram Padman                                                  *
--//         Internet Systems and Information Security Lab                  *
--//			  Polytechnic Institute of NYU                                   *
--//			  Six Metrotech Center, Brooklyn, NY 11202                       *
--//                                                                        *
--// Copyright 2008 Vikram Padman                                           *
--//                                                                        *
--// This source file may be used and distributed without                   *
--// restriction provided that this copyright statement is not              *
--// removed from the file and that any derivative work contains            *
--// the original copyright notice and the associated disclaimer.           *
--//                                                                        *
--// This source file is free software; you can redistribute it             *
--// and/or modify it under the terms of the GNU Lesser General             *
--// Public License as published by the Free Software Foundation;           *
--// either version 2.1 of the License, or (at your option) any             *
--// later version.                                                         *
--//                                                                        *
--// This source is distributed in the hope that it will be                 *
--// useful, but WITHOUT ANY WARRANTY; without even the implied             *
--// warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR                *
--// PURPOSE.  See the GNU Lesser General Public License for more           *
--// details.                                                               *
--//                                                                        *
--// You should have received a copy of the GNU Lesser General              *
--// Public License along with this source; if not, download it             *
--// from http://www.gnu.org/licenses/lgpl-2.1.html                         *
--//                                                                        *
--// WARNING                                                                *
--// This code is not fit to be used as part of any production system,      *
--// it is intended for research only.                                      *
--// This  code is buggy and will fail frequently.                          *
--//*************************************************************************
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
Library UNISIM;
use UNISIM.vcomponents.all;


entity clkDllCtrl1 is
  port(ckIn: in std_logic;
       ckout: inout std_logic;
       ckDivOut: inout std_logic;
		 rst:in std_logic);

end clkDllCtrl1;

architecture Behavioral of clkDllCtrl1 is

  component CLKDLL
    generic (CLKDV_DIVIDE : real := 2.5; -- (1.5, 2.0, 2.5,
                                         -- 3.0, 4.0, 5.0, 8.0, 16.0)
             DUTY_CYCLE_CORRECTION : Boolean := TRUE; -- (TRUE, FALSE)
             STARTUP_WAIT : boolean := FALSE); -- (TRUE, FALSE)

    port(CLK0 : out STD_ULOGIC;
         CLK180 : out STD_ULOGIC;
         CLK270 : out STD_ULOGIC;
         CLK2X : out STD_ULOGIC;
         CLK90 : out STD_ULOGIC;
         CLKDV : out STD_ULOGIC;
         LOCKED : out STD_ULOGIC;
         CLKFB : in STD_ULOGIC;
         CLKIN : in STD_ULOGIC;
         RST : in STD_ULOGIC);
  end component;
--CLKDLL Outputs
--Output Description
--CLK0 Clock at 1x CLKIN frequency
--CLK180 Clock at 1x CLKIN frequency, shifted 180o with regards to CLK0
--CLK270 Clock at 1x CLKIN frequency, shifted 270o with regards to CLK0
--CLK2X Clock at 2x CLKIN frequency, in phase with CLK0
--CLK90 Clock at 1x CLKIN frequency, shifted 90o with regards to CLK0
--CLKDV Clock at (1/n)x CLKIN frequency, n=CLKDV_DIVIDE value. CLKDV is in
--phase with CLK0.
--LOCKED CLKDLL locked
--CLKDLL R
--Libraries Guide www.xilinx.com 323
--ISE 6.3i 1-800-255-7778
  attribute CLKDV_DIVIDE : real;
  attribute DUTY_CYCLE_CORRECTION : boolean;
  attribute STARTUP_WAIT : boolean;

signal ckX2: std_logic;
--signal ckout: std_logic;
--signal ckOut: std_logic;
--signal ckDiv: std_logic;
--signal ckFB: std_logic;

begin

--Bug in the WebPack 8.1. Without this "pointless" instantiation,
--which will be removed by minimization, the design is "unroutable"
--
--   BUFG_inst1 : BUFG
--   port map (
--      O => open,   -- Clock buffer output
--      I => ckOut      -- Clock buffer input
--   );

--   BUFG_inst2 : BUFG
--   port map (
--      O => ckDivOut,  -- Clock buffer output
--      I => ckDiv      -- Clock buffer input
--   );
--

   CLKDLL_inst : CLKDLL
   port map (
      CLK0 => ckout,     -- 0 degree DLL CLK ouptput
      CLK180 => open, -- 180 degree DLL CLK output
      CLK270 => open, -- 270 degree DLL CLK output
      CLK2X => open,   -- 2X DLL CLK output
      CLK90 => open,   -- 90 degree DLL CLK output
      CLKDV => ckDivOut,   -- Divided DLL CLK out (CLKDV_DIVIDE)
      LOCKED => open, -- DLL LOCK status output
      CLKFB => ckout,   -- DLL clock feedback
      CLKIN => ckIn,   -- Clock input (from IBUFG, BUFG or DLL)
      RST => rst        -- DLL asynchronous reset input
   );

end Behavioral;
