module top_tb;
    reg A,B,C;
    reg G1,G2A,G2B;
    wire y0,y1,y2,y3,y4,y5,y6,y7;

ls138 u_ls138(A,B,C,G1,G2A,G2B,y0,y1,y2,y3,y4,y5,y6,y7);

initial begin
    $dumpfile("done");
    $dumpvars();

    G1 = 1'b1;
    G2A = 1'b0;
    G2B = 1'b0;

    {A,B,C} = 3'b000;
    #30 {A,B,C} = 3'b001;
    #30 {A,B,C} = 3'b010;
    #30 {A,B,C} = 3'b011;
    #30 {A,B,C} = 3'b100;
    #30 {A,B,C} = 3'b101;
    #30 {A,B,C} = 3'b110;
    #30 {A,B,C} = 3'b111;

    #30 G1 = 1'b0;
    #30 G1 = 1'b1;
    #30 G2A = 1'b1;

    #50;
    $finish;
end
endmodule