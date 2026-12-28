`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/25/2026 12:49:14 PM
// Design Name: 
// Module Name: full_adder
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


module full_adder(S, Cout, A, B, Cin);
    input wire A, B, Cin;
    output wire S, Cout;
    
    //declare internal nets
    wire andBCin, andACin, andAB;
    
    //Now we will use dataflow Verliog
    assign S = A ^ B ^ Cin; //Xor == ^
    assign andAB = A & B;
    assign andBCin = B & Cin;
    assign andACin = A & Cin;
    
    assign Cout = andAB | andBCin | andACin;
endmodule
