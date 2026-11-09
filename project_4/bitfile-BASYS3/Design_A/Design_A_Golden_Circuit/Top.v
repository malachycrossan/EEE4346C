`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    16:40:25 09/18/2012 
// Design Name: 
// Module Name:    Top 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module Top(
	 input [7:0] in_port,
	 output [7:0] out_port
    );


wire N1,N18,N35,N52,N69,N86,N103,N120,N137,N154,
      N171,N188,N205,N222,N239,N256,N273,N290,N307,N324,
      N341,N358,N375,N392,N409,N426,N443,N460,N477,N494,
      N511,N528,N545,N1581,N1901,N2223,N2548,N2877,N3211,N3552,N3895,N4241,
      N4591,N4946,N5308,N5672,N5971,N6123,N6150,N6160,N6170,N6180,
      N6190,N6200,N6210,N6220,N6230,N6240,N6250,N6260,N6270,N6280,
      N6287,N6288;
		

c6288 uut (
    .N1(N1), 
    .N18(N18), 
    .N35(N35), 
    .N52(N52), 
    .N69(N69), 
    .N86(N86), 
    .N103(N103), 
    .N120(N120), 
    .N137(N137), 
    .N154(N154), 
    .N171(N171), 
    .N188(N188), 
    .N205(N205), 
    .N222(N222), 
    .N239(N239), 
    .N256(N256), 
    .N273(N273), 
    .N290(N290), 
    .N307(N307), 
    .N324(N324), 
    .N341(N341), 
    .N358(N358), 
    .N375(N375), 
    .N392(N392), 
    .N409(N409), 
    .N426(N426), 
    .N443(N443), 
    .N460(N460), 
    .N477(N477), 
    .N494(N494), 
    .N511(N511), 
    .N528(N528), 
    .N545(N545), 
    .N1581(N1581), 
    .N1901(N1901), 
    .N2223(N2223), 
    .N2548(N2548), 
    .N2877(N2877), 
    .N3211(N3211), 
    .N3552(N3552), 
    .N3895(N3895), 
    .N4241(N4241), 
    .N4591(N4591), 
    .N4946(N4946), 
    .N5308(N5308), 
    .N5672(N5672), 
    .N5971(N5971), 
    .N6123(N6123), 
    .N6150(N6150), 
    .N6160(N6160), 
    .N6170(N6170), 
    .N6180(N6180), 
    .N6190(N6190), 
    .N6200(N6200), 
    .N6210(N6210), 
    .N6220(N6220), 
    .N6230(N6230), 
    .N6240(N6240), 
    .N6250(N6250), 
    .N6260(N6260), 
    .N6270(N6270), 
    .N6280(N6280), 
    .N6287(N6287), 
    .N6288(N6288)
    );

// Inputs Compressing

assign N1=!in_port[0];  assign N137=in_port[0];assign N273=!in_port[0];assign N409=in_port[0];
assign N18=!in_port[1]; assign N154=in_port[1];assign N290=!in_port[1];assign N426=in_port[1];
assign N35=!in_port[2]; assign N171=in_port[2];assign N307=!in_port[2];assign N443=in_port[2];
assign N52=!in_port[3]; assign N188=in_port[3];assign N324=!in_port[3];assign N460=in_port[3];
assign N69=!in_port[4]; assign N205=in_port[4];assign N341=!in_port[4];assign N477=in_port[4];
assign N86=!in_port[5]; assign N222=in_port[5];assign N358=!in_port[5];assign N494=in_port[5];
assign N103=!in_port[6];assign N239=in_port[6];assign N375=!in_port[6];assign N511=in_port[6];
assign N120=!in_port[7];assign N256=in_port[7];assign N392=!in_port[7];assign N528=in_port[7];

//Output Compressing

assign out_port[0]=(N545  ^ N1581 )^(N1901 ^ N2223);
assign out_port[1]=(N2548 & N2877 )^(N3211 & N3552); 
assign out_port[2]=(N3895 | N4241 )^(N4591 | N4946); 
assign out_port[3]=(N5308 ^ N5672 )^(N5971 ^ N6123); 
assign out_port[4]=(N6150 & N6160 )^(N6170 & N6180); 
assign out_port[5]=(N6190 | N6200 )^(N6210 | N6220); 
assign out_port[6]=(N6230 ^ N6240 )^(N6250 ^ N6260); 
assign out_port[7]=(N6270 & N6280 )^(N6287 & N6288); 
		
endmodule
