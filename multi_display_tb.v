`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/02/2025 10:20:38 AM
// Design Name: 
// Module Name: multi_display_tb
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

//`timescale 1ns/1ps  //set timescale for waveform

module multi_display_tb();

reg clk; reg [15:0]bcd_in;
wire [3:0]anode; wire dp,a,b,c,d,e,f,g;

multi_display dut(.clk(clk), .bcd_in(bcd_in), .anode(anode), 
                  .dp(dp),.a(a),.b(b),.c(c),.d(d),.e(e),.f(f),.g(g));
                
initial clk = 0;        //initialize clock  
always #5 clk = ~clk;   //toggle clock
                  
initial begin //make sure delays are long enough
    bcd_in = 16'b1001011001110011;  //9|6|7|3
    repeat (1024*4) @(posedge clk);   //wait 1024*4 clock cycles (for all values)
    bcd_in = 16'b0001100001010100; //1|8|5|4
    repeat (1024*4) @(posedge clk);
    $finish;
    end
endmodule
