module CRK_G1(clk,key_n,clk_1hz,clk_2hz,key_pulse);
	parameter CLK_HZ = 50000000;
	input clk;
	input key_n;
	output reg clk_1hz;
	output reg clk_2hz;
	output key_pulse;

	reg [1:0] key_sync;
	reg key_db;
	reg key_db_d;
	reg [19:0] db_cnt;
	reg [24:0] cnt_1hz;
	reg [23:0] cnt_2hz;

	localparam integer ONE_HZ_MAX = (CLK_HZ / 2) - 1;
	localparam integer TWO_HZ_MAX = (CLK_HZ / 4) - 1;
	localparam integer DB_MAX = (CLK_HZ / 50) - 1;

	assign key_pulse = key_db_d && !key_db;

	initial
	begin
		clk_1hz = 1'b0;
		clk_2hz = 1'b0;
		key_sync = 2'b11;
		key_db = 1'b1;
		key_db_d = 1'b1;
		db_cnt = 20'd0;
		cnt_1hz = 25'd0;
		cnt_2hz = 24'd0;
	end

	// Two-stage sync and about 20ms debounce for the active-low key.
	always@(posedge clk)
	begin
		key_sync <= {key_sync[0], key_n};

		if(key_sync[1] == key_db)
			db_cnt <= 20'd0;
		else if(db_cnt == DB_MAX)
		begin
			key_db <= key_sync[1];
			db_cnt <= 20'd0;
		end
		else
			db_cnt <= db_cnt + 1'b1;

		key_db_d <= key_db;
	end

	// 1Hz square wave, 0.5s high + 0.5s low.
	always@(posedge clk)
	begin
		if(cnt_1hz == ONE_HZ_MAX)
		begin
			cnt_1hz <= 25'd0;
			clk_1hz <= ~clk_1hz;
		end
		else
			cnt_1hz <= cnt_1hz + 1'b1;
	end

	// 2Hz square wave, 0.25s high + 0.25s low.
	always@(posedge clk)
	begin
		if(cnt_2hz == TWO_HZ_MAX)
		begin
			cnt_2hz <= 24'd0;
			clk_2hz <= ~clk_2hz;
		end
		else
			cnt_2hz <= cnt_2hz + 1'b1;
	end
endmodule
