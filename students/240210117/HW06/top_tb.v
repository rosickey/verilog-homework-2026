// 240210117 乐奕子豪  HW06 : 74LS138 测试平台
`timescale 1ns / 1ps
module top_tb;
    reg  A0, A1, A2;
    reg  E1, E2, E3;
    wire Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;

    ls138 uut (A0, A1, A2, E1, E2, E3, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

    initial begin
        $dumpfile("sim.vcd");
        $dumpvars(0, top_tb);

        E1 = 1; E2 = 0; E3 = 0;
        {A2, A1, A0} = 3'b000;
        #10 {A2, A1, A0} = 3'b001;
        #10 {A2, A1, A0} = 3'b010;
        #10 {A2, A1, A0} = 3'b011;
        #10 {A2, A1, A0} = 3'b100;
        #10 {A2, A1, A0} = 3'b101;
        #10 {A2, A1, A0} = 3'b110;
        #10 {A2, A1, A0} = 3'b111;
        #10 E1 = 0;
        #10 E1 = 1; E2 = 1;
        #10 E2 = 0; E3 = 1;
        #10 E3 = 0;
        #10 $finish;
    end
endmodule
