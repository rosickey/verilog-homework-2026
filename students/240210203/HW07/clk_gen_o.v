module clk_gen_o(clk_in, clk_1hz, clk_2hz);
    input clk_in;       
    output reg clk_1hz;    
    output reg clk_2hz;    
    reg [7:0] cnt;         

    initial
    begin
        cnt = 8'd0;
        clk_1hz = 1'b0;
        clk_2hz = 1'b0;
    end

    always @(posedge clk_in)
    begin
        if (cnt == 8'd249)
        begin
            cnt <= 8'd0;
            clk_1hz <= ~clk_1hz;       
            clk_2hz <= ~clk_2hz;       
        end
        else
        begin
            cnt <= cnt + 1'b1;
            if (cnt == 8'd124)
                clk_2hz <= ~clk_2hz;   
        end
    end
endmodule