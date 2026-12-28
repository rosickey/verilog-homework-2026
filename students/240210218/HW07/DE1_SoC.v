module DE1_SoC(CLOCK_500Hz, KEY, LEDR, HEX0);
    input CLOCK_500Hz;
    input [3:0] KEY;
    output [9:0] LEDR;
    output [6:0] HEX0;

    reg [3:0] por;
    reg [1:0] key_sync;
    reg [1:0] db_cnt;
    reg key_db;
    reg key_db_d;

    initial
    begin
        por = 4'd0;
        key_sync = 2'b11;
        db_cnt = 2'd0;
        key_db = 1'b1;
        key_db_d = 1'b1;
    end

    always @(posedge CLOCK_500Hz)
    begin
        if(por != 4'hf)
            por <= por + 4'd1;
    end

    always @(posedge CLOCK_500Hz)
    begin
        key_sync <= {key_sync[0], KEY[0]};
        if(key_sync[1] != key_db)
        begin
            if(db_cnt >= 2'd2)
            begin
                key_db <= key_sync[1];
                db_cnt <= 2'd0;
            end
            else
                db_cnt <= db_cnt + 2'd1;
        end
        else
            db_cnt <= 2'd0;
    end

    always @(posedge CLOCK_500Hz)
        key_db_d <= key_db;

    wire press;
    wire rst;
    wire [9:0] q;
    wire cout;
    wire clk_1hz;
    wire clk_2hz;
    wire a, b, c, d, e, f, g;

    assign press = key_db_d & ~key_db;
    assign rst = (por != 4'hf) | q[3];

    cd4017 u_cd4017(CLOCK_500Hz, rst, ~press, cout, q);
    cd4511 u_cd4511(q[1], q[2], 1'b0, 1'b0, a, b, c, d, e, f, g);

    clk_gen_o #(250, 250) u_clk_1hz(CLOCK_500Hz, clk_1hz);
    clk_gen_o #(125, 125) u_clk_2hz(CLOCK_500Hz, clk_2hz);

    assign HEX0 = ~{g, f, e, d, c, b, a};
    assign LEDR[0] = (q[1] & clk_1hz) | (q[2] & clk_2hz);
    assign LEDR[9:1] = 9'b0;
endmodule
