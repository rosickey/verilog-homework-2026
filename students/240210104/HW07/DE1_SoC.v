module DE1_SoC(KEY_N, LEDR, HEX0_N);
	input  [3:0] KEY_N;
	output [9:0] LEDR;
	output [6:0] HEX0_N;
	parameter QUARTER = 24'd12_500_000;     // 0.25s @50MHz
	wire        clk;
	wire [9:0]  q;
	wire        a, b, c, d, e, f, g;
	reg  [23:0] pc = 24'd0;
	reg  [1:0]  ph = 2'd0;
	clk_gen u_clk (clk);
	cd4017 u4017 (~KEY_N[0], q[3], 1'b0, , q);
	cd4511 u4511 (q[1], q[2], 1'b0, 1'b0, a, b, c, d, e, f, g);
	always @(posedge clk)
		if (pc == QUARTER - 1) begin pc <= 24'd0; ph <= ph + 1'd1; end
		else pc <= pc + 1'd1;
	assign HEX0_N = ~{g, f, e, d, c, b, a};
	assign LEDR[0] = (q[1] & ph[1]) | (q[2] & ph[0]);
	assign LEDR[9:1] = 9'd0;
endmodule
