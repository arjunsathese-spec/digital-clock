`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.07.2026 14:38:10
// Design Name: 
// Module Name: digitalclk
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
// Code your design here
module digital_clk(input clk,
                   input rst,
                   output reg[5:0] hrs,
                   output reg[5:0] min,
                   output reg[5:0] sec);
 // reg c_hrs;
  //reg c_min;
 // reg c_sec;
  always@(posedge clk or posedge rst)begin
    if(rst)begin
      sec<=0;
      min<=0;
      hrs<=0;
    end
    else begin
      if(sec==59)begin
      sec<=0;
      if(min==59)begin
        min<=0;
        if(hrs==23)begin
           hrs<=0;
        end
        else hrs<=hrs+1;
      end
        else min<=min+1;
    end
         else  sec<=sec+1;
  end
  end
endmodule
  

