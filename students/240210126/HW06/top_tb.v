module top_tb;
    wire [7:0] Y;
    reg a,b,c;
    reg e1,e2,e3;

    decoder3_8 u_decoder3_8(Y,a,b,c,e1,e2,e3);

    initial
    begin
        $dumpfile("wave.vcd");
        $dumpvars(0,top_tb);

        e1=0; e2=0; e3=0; a=0; b=0; c=0; #100;
        e1=1; e2=1; e3=0; #100;
        e1=1; e2=0; e3=1; #100;
        e1=1; e2=0; e3=0;

        a=0; b=0; c=0; #100;
        a=1; b=0; c=0; #100;
        a=0; b=1; c=0; #100;
        a=1; b=1; c=0; #100;
        a=0; b=0; c=1; #100;
        a=1; b=0; c=1; #100;
        a=0; b=1; c=1; #100;
        a=1; b=1; c=1; #100;

        #100 $finish;
    end
endmodule
