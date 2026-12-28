`timescale 1ns/1ps

module top_tb;
    reg A,B,C,G1,G2A,G2B;
    wire [2:0] addr;
    wire [7:0] Y;
    integer i;

    sn74ls138 u1(A,B,C,G1,G2A,G2B,Y);
    assign addr={C,B,A};

    initial
    begin
        {G1,G2A,G2B}=3'b000;
        {C,B,A}=3'b000;
        #10 G1=1;
        for(i=0;i<8;i=i+1)
        begin
            {C,B,A}=i[2:0];
            #10;
        end
        G2A=1;
        #10 G2A=0;
        #10 G2B=1;
        #10 G2B=0;
        #10 $finish;
    end

    initial
    begin
        $dumpfile("done.vcd");
        $dumpvars(0,top_tb);
    end
endmodule
