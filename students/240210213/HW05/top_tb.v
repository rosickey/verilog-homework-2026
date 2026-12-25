module top_tb;
reg A0,A1,A2,A3;
wire a,b,c,d,e,f,g;
cd4511 u_cd4511(A0, A1, A2, A3, a, b, c, d, e, f, g);

initial
begin
    {A3,A2,A1,A0} = 4'b0000;    #10;
    {A3,A2,A1,A0} = 4'b0001;    #10;
    {A3,A2,A1,A0} = 4'b0010;    #10;
    {A3,A2,A1,A0} = 4'b0011;    #10;
    {A3,A2,A1,A0} = 4'b0100;    #10;
    {A3,A2,A1,A0} = 4'b0101;    #10;
    {A3,A2,A1,A0} = 4'b0110;    #10;
    {A3,A2,A1,A0} = 4'b0111;    #10;
    {A3,A2,A1,A0} = 4'b1000;    #10;
    {A3,A2,A1,A0} = 4'b1001;    #10;
    {A3,A2,A1,A0} = 4'b1010;    #10;
    {A3,A2,A1,A0} = 4'b1011;    #10;
    {A3,A2,A1,A0} = 4'b1100;    #10;
    {A3,A2,A1,A0} = 4'b1101;    #10;
    {A3,A2,A1,A0} = 4'b1110;    #10;
    {A3,A2,A1,A0} = 4'b1111;    #10;
    $finish;
end

initial
begin
    $dumpfile("report");
    $dumpvars();
end

endmodule