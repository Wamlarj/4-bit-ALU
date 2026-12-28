`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/25/2026 11:58:11 AM
// Design Name: 
// Module Name: two_one_mux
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


module two_one_mux(Y,A,B,S);
    /* We ,ust provide more detail about what y,a,b,s are here so our code can use them */
    /* Declare external nets */
    output wire Y; //declare an output Y of type wire. By default a wire is 1-bit wide!
    input wire A, B, S; //declare inputs A, B, S of type wire.
    
    /* declare internal nets - notice how these are not visible in the module interface!*/
    wire notS; //will hold the value of S'
    wire andA; //output of and0
    wire andB; //output of and1
    
    /*instantiate gate level modules - now we will use the signals we declared */
    not not0(notS, S); //syntax is (output, input)
    and and0(andA, notS, A); //syntax is (output. input1, inoput2)
    and and1(andB, S, B);
    or or0(Y, andA, andB);
    
    /* Syntax in general: "module_type instance_name(output, input_1, input_2, etc.);"
    later we will use this syntax to call this module by typing 
    "two_one_mux_my_mux_instanec_(Y_out, A_in, B_in, S_in);" */
endmodule
