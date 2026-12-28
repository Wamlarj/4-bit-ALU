`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/25/2026 12:30:09 PM
// Design Name: 
// Module Name: four_bit_mux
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


module four_bit_mux(Y, A, B, S);
    /*Declare output and input ports */
    input wire [3:0] A, B;
    input wire S;
    output wire [3:0] Y; //this was added by yours truly a 4 bit wide output wire Y
    
    /* instantiate the user defined modules (2:1 MUX's) we made in part 1.
    remember that we defined out two_one_mux to only handle single bit inputs and outputs */
    two_one_mux MUX0(Y[0], A[0], B[0], S); //use A[0] to index first bit of A
    two_one_mux MUX1(Y[1], A[1], B[1], S);
    two_one_mux MUX2(Y[2], A[2], B[2], S);
    two_one_mux MUX3(Y[3], A[3], B[3], S);
endmodule
