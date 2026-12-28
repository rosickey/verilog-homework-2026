module clk_gen(clk_in, rst_n, clk_1hz, clk_2hz);
input clk_in;
input rst_n;
output clk_1hz;
output clk_2hz;

reg [25:0] cnt_1hz;
reg clk_1hz;
reg [24:0] cnt_2hz;
reg clk_2hz;

always @(posedge clk_in or negedge rst_n)
begin
    if(!rst_n)
    begin
        cnt_1hz <= 26'd0;
        clk_1hz <= 1'b0;
    end
    else if(cnt_1hz == 26'd2499)
    begin
        cnt_1hz <= 26'd0;
        clk_1hz <= ~clk_1hz;
    end
    else
    begin
        cnt_1hz <= cnt_1hz + 1'b1;
    end
end

always @(posedge clk_in or negedge rst_n)
begin
    if(!rst_n)
    begin
        cnt_2hz <= 25'd0;
        clk_2hz <= 1'b0;
    end
    else if(cnt_2hz == 25'd12499)
    begin
        cnt_2hz <= 25'd0;
        clk_2hz <= ~clk_2hz;
    end
    else
    begin
        cnt_2hz <= cnt_2hz + 1'b1;
    end
end

endmodule

