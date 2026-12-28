`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/25/2026 01:24:00 PM
// Design Name: 
// Module Name: four_bit_alu
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: a
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module four_bit_alu(
    output wire [3:0] Result, // 4 bit output
    output wire Overflow, // 1 bit overflow
    input wire [3:0] opA, opB, //4 bit operands
    input wire [1:0] ctrl //2 bit control 

    );
    
    wire [3:0] add_sub_result; //output of add/sub unit
    wire [3:0] and_result; //output of and operation
    wire add_sub_overflow; //final val of overflow should not be 1 if we are in AND mode
    
    add_sub as0(add_sub_result, add_sub_overflow, opA, opB, ctrl[1]);
    
    assign Overflow = add_sub_overflow & ctrl[0];
    
    assign and_result = opA & opB;

    
    four_bit_mux fbm(Result, and_result, add_sub_result, ctrl[0]);
    
endmodule
