module top_tb;
reg D, C, B, A;
wire a, b, c, d, e, f, g;
cd4511 seg_decoder (
    .D(D),
    .C(C),
    .B(B),
    .A(A),
    .a(a),
    .b(b),
    .c(c),
    .d(d),
    .e(e),
    .f(f),
    .g(g)
);
initial begin
    $dumpfile("top_tb.vcd");
    $dumpvars;
    {D,C,B,A} = 4'h0; #20;
    {D,C,B,A} = 4'h1; #20;
    {D,C,B,A} = 4'h2; #20;
    {D,C,B,A} = 4'h3; #20;
    {D,C,B,A} = 4'h4; #20;
    {D,C,B,A} = 4'h5; #20;
    {D,C,B,A} = 4'h6; #20;
    {D,C,B,A} = 4'h7; #20;
    {D,C,B,A} = 4'h8; #20;
    {D,C,B,A} = 4'h9; #20;
    {D,C,B,A} = 4'hA; #20;
    {D,C,B,A} = 4'hB; #20;
    {D,C,B,A} = 4'hC; #20;
    {D,C,B,A} = 4'hD; #20;
    {D,C,B,A} = 4'hE; #20;
    {D,C,B,A} = 4'hF; #20;
    $finish;
end
endmodule