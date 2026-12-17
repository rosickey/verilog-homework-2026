module top_tb;
reg [3:0] bcd;
wire a,b,c,d,e,f,g;

cd4511 u_cd4511(
    .A(bcd[0]), .B(bcd[1]), .C(bcd[2]), .D(bcd[3]),
    .a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g)
);

integer i;

initial
begin
    $dumpfile("wave.vcd");          // 波形文件，GTKWave 打开
    $dumpvars();
    bcd = 4'd0;                     // 先显示 0
    for(i = 1; i <= 15; i = i + 1)
    begin
        #20 bcd = i;                // 依次送 1~15，10~15 应消隐
    end
    #20 $finish();
end
endmodule
