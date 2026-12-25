`timescale 1ns / 1ns
module top_tb;

reg G1, G2A, G2B;
reg C, B, A;
wire [7:0] Y;


74ls138 u_74ls138(
    .G1(G1),
    .G2A(G2A),
    .G2B(G2B),
    .C(C),
    .B(B),
    .A(A),
    .Y(Y)
);

initial begin
    G1 = 0; G2A = 0; G2B = 0;
    C = 0; B = 0; A = 0;
    #20;

  
    G1 = 1; G2A = 0; G2B = 0;
    {C,B,A} = 3'b000; #20;
    {C,B,A} = 3'b001; #20;
    {C,B,A} = 3'b010; #20;
    {C,B,A} = 3'b011; #20;
    {C,B,A} = 3'b100; #20;
    {C,B,A} = 3'b101; #20;
    {C,B,A} = 3'b110; #20;
    {C,B,A} = 3'b111; #20;

 
    G1 = 0;
    #20;
    $finish;
end

endmodule
