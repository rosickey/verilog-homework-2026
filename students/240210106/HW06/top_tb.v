module top_tb;
reg G1, G2A, G2B;
reg A2,A1,A0;
wire Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7;

ls138 uut(
    G1, G2A, G2B,
    A2, A1, A0,
    Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7
);

initial begin
    $dumpfile("ls138.vcd");
    $dumpvars(0, top_tb);

    G1 = 0; G2A = 0; G2B = 0;
    #20;
    G1 = 1; G2A = 0; G2B = 0;

    {A2,A1,A0}=3'b000;
    #20;
    {A2,A1,A0}=3'b001;
    #20;
    {A2,A1,A0}=3'b010;
    #20;
    {A2,A1,A0}=3'b011;
    #20;
    {A2,A1,A0}=3'b100;
    #20;
    {A2,A1,A0}=3'b101;
    #20;
    {A2,A1,A0}=3'b110;
    #20;
    {A2,A1,A0}=3'b111;
    #20;

    $finish;
end
endmodule
