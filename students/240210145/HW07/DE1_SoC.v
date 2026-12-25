module DE1_SoC(CLOCK_500Hz,KEY,LEDR,HEX0);
	input				CLOCK_500Hz;
	input	[3:0]		KEY;
	output	[9:0]		LEDR;
	output	[6:0]		HEX0;

	reg	[1:0]	key;
	reg			rst;
	wire		press;
	wire		rst_cnt;
	wire	[9:0]	q;
	wire		cout;
	wire		clk_1hz;
	wire		clk_2hz;
	wire	[3:0]	bcd;
	wire		a,b,c,d,e,f,g;

	initial
	begin
		key = 2'b11;
		rst = 1'b1;
	end

	always@(posedge CLOCK_500Hz)
	begin
		key <= {key[0],KEY[0]};
		rst <= 1'b0;
	end

	assign press = key[1] & ~key[0];
	assign rst_cnt = rst | q[3];

	cd4017 u_cnt(CLOCK_500Hz,rst_cnt,~press,cout,q);

	clk_gen_o u_clk1(CLOCK_500Hz,clk_1hz);
	clk_gen_o #(125,125) u_clk2(CLOCK_500Hz,clk_2hz);

	assign bcd = {2'b00,q[2],q[1]};

	cd4511 u_dec(bcd[3],bcd[2],bcd[1],bcd[0],a,b,c,d,e,f,g);

	assign HEX0 = ~{g,f,e,d,c,b,a};
	assign LEDR = {9'b0,(q[1] & clk_1hz) | (q[2] & clk_2hz)};
endmodule
