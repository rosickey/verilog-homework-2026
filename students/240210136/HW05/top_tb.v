`timescale 1ns/1ns

module top_tb;

reg D, C, B, A;
reg LE, LT_n, BI_n;
wire a, b, c, d, e, f, g;

cd4511 u_cd4511(
    D, C, B, A,
    LE, LT_n, BI_n,
    a, b, c, d, e, f, g
);

initial begin
    D = 0; C = 0; B = 0; A = 0;
    LE = 0; LT_n = 1; BI_n = 1;
    
    #10 LT_n = 0;
    #10 LT_n = 1; BI_n = 0;
    #10 BI_n = 1;
    
    #10 {D, C, B, A} = 4'b0000;
    #10 {D, C, B, A} = 4'b0001;
    #10 {D, C, B, A} = 4'b0010;
    #10 {D, C, B, A} = 4'b0011;
    #10 {D, C, B, A} = 4'b0100;
    #10 {D, C, B, A} = 4'b0101;
    #10 {D, C, B, A} = 4'b0110;
    #10 {D, C, B, A} = 4'b0111;
    #10 {D, C, B, A} = 4'b1000;
    #10 {D, C, B, A} = 4'b1001;
    #10 {D, C, B, A} = 4'b1010;
    
    #10 LE = 1;
    #10 {D, C, B, A} = 4'b0000;
    #20;
    
    $finish;
end

initial begin
    $dumpfile("wave.vcd");
    $dumpvars;
end

endmodule