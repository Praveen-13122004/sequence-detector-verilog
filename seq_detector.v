`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.12.2026 20:40:58
// Design Name: 
// Module Name: seq_detector
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module seq_detector(
input x,clk,reset,
output y
    );
 wire q1,q2;
 wire w1,w2,w3,w4,w5,w6;
 dff d1(w3,clk,reset,q1);
 dff d2(w5,clk,reset,q2);
 
 and a1(w1,x,q1);
 and a2(w2,x,q2);
 or o1(w3,w1,w2);
 
 not n1(w6,q2);
 and a3(w4,x,w6);
 or o2(w5,w1,w4);
 
 and a4(y,q1,q2);
 
 
    
endmodule

module dff(input d,clk,reset,output reg q);
always@(posedge clk or posedge reset)
begin
    if(reset)
     q<=1'b0;
    else
    q<=d; 
end



endmodule
