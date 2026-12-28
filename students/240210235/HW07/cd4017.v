module cd4017(clk, rst, inh, cout, q);
    input clk;
    input rst;
    input inh;
    output cout;
    output [9:0] q;
    reg [9:0] q = 10'b0000000001;
    assign cout = q[4];
    always @(posedge clk) begin
        if (rst)
            q <= 10'b0000000001;
        else if (!inh) begin
            if (q[4])
                q <= 10'b0000000001;
            else
                q <= {q[8:0], q[9]};
        end
    end
endmodule