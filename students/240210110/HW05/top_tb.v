module top_tb;
    reg A,B,C,D;
    wire a,b,c,d,e,f,g;

cd4511 u_cd4511( A,B,C,D,a,b,c,d,e,f,g);

initial begin
    $dumpfile("done");
    $dumpvars();

    {A,B,C,D}=4'b0000;
    #40 {A,B,C,D}=4'b0001;
    #40 {A,B,C,D}=4'b0010;
    #40 {A,B,C,D}=4'b0011;
    #40 {A,B,C,D}=4'b0100;
    #40 {A,B,C,D}=4'b0101;
    #40 {A,B,C,D}=4'b0110;
    #40 {A,B,C,D}=4'b0111;
    #40 {A,B,C,D}=4'b1000;
    #40 {A,B,C,D}=4'b1001;
    #40 {A,B,C,D}=4'b1010;

    #50;
    $finish;
end
endmodule