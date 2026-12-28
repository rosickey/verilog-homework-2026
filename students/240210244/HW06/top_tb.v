module top_tb;
 reg A,B,C,G1,G2A,G2B;
 wire Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7;
 ls138 u138(A,B,C,G1,G2A,G2B,Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7);
 initial
 begin
     $dumpfile("wave.vcd");
     $dumpvars(0,top_tb);
     G1=1;G2A=0;G2B=0;
     #10 {C,B,A}=3'd0;
     #10 {C,B,A}=3'd1;
     #10 {C,B,A}=3'd2;
     #10 {C,B,A}=3'd3;
     #10 {C,B,A}=3'd4;
     #10 {C,B,A}=3'd5;
     #10 {C,B,A}=3'd6;
     #10 {C,B,A}=3'd7;
     #10 G1=0;
     #10 {C,B,A}=3'd0;
     #10 G1=1;G2A=1;
     #10 {C,B,A}=3'd1;
     #10 G2A=0;G2B=1;
     #10 {C,B,A}=3'd2;
     #20 $finish;
 end
 endmodule