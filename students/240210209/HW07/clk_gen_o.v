module clk_gen(clk, clk_1hz, clk_2hz);
		parameter HALF_2HZ = 125;		
		input clk;
		output clk_1hz, clk_2hz;
		reg clk_1hz, clk_2hz;
		reg [23:0] cnt;

		initial
		begin
			cnt = 24'd0;
			clk_1hz = 1'b0;
			clk_2hz = 1'b0;
		end

		always@(posedge clk)
		begin
			if (cnt == HALF_2HZ - 1)
			begin
				cnt <= 24'd0;
				clk_2hz <= ~clk_2hz;			
				if (clk_2hz == 1'b1)
					clk_1hz <= ~clk_1hz;		
			end
			else
				cnt <= cnt + 1'b1;
		end
endmodule
