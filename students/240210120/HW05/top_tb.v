module top_tb;
    reg A, B, C, D;
    wire a, b, c, d, e, f, g;
    wire [3:0] bcd;
    wire [6:0] seg;

    cd4511 uut(A, B, C, D, a, b, c, d, e, f, g);

    assign bcd = {D, C, B, A};
    assign seg = {a, b, c, d, e, f, g};

    initial
    begin
        $dumpfile("top_tb.vcd");
        $dumpvars();
        {D,C,B,A} = 4'd0; #20;
        $display("BCD=%0d {a..g}=%b", {D,C,B,A}, {a,b,c,d,e,f,g});
        {D,C,B,A} = 4'd1; #20;
        $display("BCD=%0d {a..g}=%b", {D,C,B,A}, {a,b,c,d,e,f,g});
        {D,C,B,A} = 4'd2; #20;
        $display("BCD=%0d {a..g}=%b", {D,C,B,A}, {a,b,c,d,e,f,g});
        {D,C,B,A} = 4'd3; #20;
        $display("BCD=%0d {a..g}=%b", {D,C,B,A}, {a,b,c,d,e,f,g});
        {D,C,B,A} = 4'd4; #20;
        $display("BCD=%0d {a..g}=%b", {D,C,B,A}, {a,b,c,d,e,f,g});
        {D,C,B,A} = 4'd5; #20;
        $display("BCD=%0d {a..g}=%b", {D,C,B,A}, {a,b,c,d,e,f,g});
        {D,C,B,A} = 4'd6; #20;
        $display("BCD=%0d {a..g}=%b", {D,C,B,A}, {a,b,c,d,e,f,g});
        {D,C,B,A} = 4'd7; #20;
        $display("BCD=%0d {a..g}=%b", {D,C,B,A}, {a,b,c,d,e,f,g});
        {D,C,B,A} = 4'd8; #20;
        $display("BCD=%0d {a..g}=%b", {D,C,B,A}, {a,b,c,d,e,f,g});
        {D,C,B,A} = 4'd9; #20;
        $display("BCD=%0d {a..g}=%b", {D,C,B,A}, {a,b,c,d,e,f,g});
        $finish;
    end
endmodule