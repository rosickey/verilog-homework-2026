module top_tb;
reg [2:0] sel;
reg G1,G2A,G2B;
wire Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7;

ls138 u_ls138(sel[0], sel[1], sel[2], G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

integer i;

initial
begin
    $dumpfile("wave.vcd");          // 波形文件，GTKWave 打开
    $dumpvars();
    G1 = 1;  G2A = 0;  G2B = 0;     // 使能有效
    sel = 3'd0;                     // 先选 0
    for(i = 1; i <= 7; i = i + 1)
    begin
        #20 sel = i;                // 依次选 1~7
    end
    #20 G1  = 0;                    // G1 拉低，应全高
    #20 G1  = 1;                    // 恢复
    #20 G2A = 1;                    // G2A 拉高，应全高
    #20 G2A = 0;                    // 恢复
    #20 G2B = 1;                    // G2B 拉高，应全高
    #20 G2B = 0;                    // 恢复
    #20 $finish();
end
endmodule
