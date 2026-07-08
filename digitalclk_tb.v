`timescale 1ns / 1ns
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.07.2026 14:39:12
// Design Name: 
// Module Name: digitalclk_tb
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


module tb();
  reg clk;
  reg rst;
  wire [5:0] hrs;
  wire [5:0] sec;
  wire [5:0] min;
  digital_clk test(.clk(clk),.rst(rst),.hrs(hrs),.min(min),.sec(sec));
  time sim=64'd70000000000;
  initial begin
    clk=1'b0;
    rst=1'b1;
    #10
    rst=1'b0;
  end
  always begin
     #500000000;
    clk=~clk;
   
end
  initial begin
     $monitor("Time=%0t hrs=%0d min=%0d sec=%0d",
              $time, hrs, min, sec);
    #sim;   // run for 70 seconds
    $finish;
end
endmodule
 
  
