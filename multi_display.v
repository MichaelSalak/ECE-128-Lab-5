`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/01/2025 09:58:44 AM
// Design Name: 
// Module Name: multi_display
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


//top module
module multi_display(input clk, input [15:0]bcd_in, 
                     output [3:0]anode, output dp,a,b,c,d,e,f,g);
                     
wire [3:0] val;

anodeGen digit(.clk(clk), .bcd_in(bcd_in), .anode(anode), .val(val));
segConv seg(.num(val),.dp(dp),.a(a),.b(b),.c(c),.d(d),.e(e),.f(f),.g(g));

endmodule


//select digit 
//every non-combinational assignment becomes a register (FF/Slice Register)
module anodeGen(input clk, input [15:0]bcd_in, output reg [3:0]anode, 
                output reg [3:0] val);

reg [9:0] count = 0; 
initial begin
    anode <= 4'b1110; //initialize
    val <= 4'b0000;
    count <= 0;
end

always @(posedge clk) begin
    count <= count + 1;
    if(count == 1023) begin   //count 2^10-1 clock cycles
        anode <= {anode[0],anode[3:1]};	//shift current anode
        count <= 0;  //overwrite count++, reset count
    end
    case(anode)
        4'b1110: val <= bcd_in[3:0];
        4'b1101: val <= bcd_in[7:4];
        4'b1011: val <= bcd_in[11:8];
        4'b0111: val <= bcd_in[15:12];
    endcase
end
endmodule


//seven segment converter
module segConv(input [3:0]num, output reg dp,a,b,c,d,e,f,g);
               
always @(*) begin
    dp = 1'b1;   //default decimal value
    case(num)   //active low
        4'b0000: {a,b,c,d,e,f,g} = 7'b0000001;
        4'b0001: {a,b,c,d,e,f,g} = 7'b1001111;
        4'b0010: {a,b,c,d,e,f,g} = 7'b0010010;
        4'b0011: {a,b,c,d,e,f,g} = 7'b0000110;
        4'b0100: {a,b,c,d,e,f,g} = 7'b1001100;
        4'b0101: {a,b,c,d,e,f,g} = 7'b0100100;
        4'b0110: {a,b,c,d,e,f,g} = 7'b0100000;
        4'b0111: {a,b,c,d,e,f,g} = 7'b0001111;
        4'b1000: {a,b,c,d,e,f,g} = 7'b0000000;
        4'b1001: {a,b,c,d,e,f,g} = 7'b0001100;
        default: {a,b,c,d,e,f,g} = 7'b1111111;
    endcase
end
endmodule
