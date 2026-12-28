`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/25/2026 01:07:42 PM
// Design Name: 
// Module Name: add_sub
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


module add_sub(output wire [3:0] Sum, 
    output wire Overflow, //1 bit overflow
    input wire [3:0] opA, opB, //4 bit operands
    input wire opSel //opSel 1 = sub, 0 = add
    );
    
    wire [3:0] notB;
    wire c0, c1, c2, c3;
    
    assign notB[0] = opB[0] ^ opSel; //if opsel = 1, invert B
    assign notB[1] = opB[1] ^ opSel;
    assign notB[2] = opB[2] ^ opSel;
    assign notB[3] = opB[3] ^ opSel;
    
    full_adder adder0(Sum[0], c0, opA[0], notB[0], opSel); //opSel is the Cin,
    full_adder adder1(Sum[1], c1, opA[1], notB[1], c0); // now Cout of adder 0 is the Cin here
    full_adder adder2(Sum[2], c2, opA[2], notB[2], c1);
    full_adder adder3(Sum[3], c3, opA[3], notB[3], c2);
    
    assign Overflow = c3 ^ c2; // overflow detection
endmodule
