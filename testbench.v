`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.12.2026 21:22:37
// Design Name: 
// Module Name: testbench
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


module testbench(

    );
    reg x ,clk, reset;
    wire y;
    seq_detector dut(x,clk,reset,y);
    
    initial clk = 0;
always #5 clk = ~clk;

initial begin
    reset = 1;
    x = 0;

    #10 reset = 0;

    @(negedge clk) x = 1;
    @(negedge clk) x = 0;
    @(negedge clk) x = 1;
    @(negedge clk) x = 1;

    @(negedge clk) x = 0;
    @(negedge clk) x = 1;
    @(negedge clk) x = 1;

end
    
endmodule
