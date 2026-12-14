模块 tb_cd4511;
    reg A、B、C、D;
    电线 a, b, c, d, e, f, g;
    cd4511 呃 (A, B, C, D, A, B, C, D, E, F, G);
    初始
    开始
        $dumpfile("done.vcd");
        $dumpvars();
        {D, C, B, A}= 4'd0; #20;
        {D, C, B, A}= 4'd1; #20;
        {D, C, B, A}= 4'd2; #20;
        {D, C, B, A}= 4'd3; #20;
        {D, C, B, A}= 4'd4; #20;
        {D, C, B, A}= 4'd5; #20;
        {D, C, B, A}= 4'd6; #20;
        {D, C, B, A}= 4'd7; #20;
        {D, C, B, A}= 4'd8; #20;
        {D, C, B, A}= 4'd9; #20;
        $finish;
    结束
端模块
