module clk_gen_o(clk_500hz, zkb, zq, clk);
		input clk_500hz;
		input [7:0] zkb;
		input [7:0] zq;
		output clk;
		reg clk;
		integer high;
		integer cnt;

		initial
		begin
			clk = 1'b0;
			cnt = 0;
		end

		always@(posedge clk_500hz)
		begin
			high = zq * zkb / 100;
			if (clk == 1'b0)
			begin
				if (cnt >= (zq - high) * 5 - 1)
				begin
					clk <= 1'b1;
					cnt <= 0;
				end
				else
					cnt <= cnt + 1;
			end
			else
			begin
				if (cnt >= high * 5 - 1)
				begin
					clk <= 1'b0;
					cnt <= 0;
				end
				else
					cnt <= cnt + 1;
			end
		end
endmodule
