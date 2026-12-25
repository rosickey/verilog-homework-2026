module tb_74ls138;
    reg  G1,G2A,G2B,A,B,C;
    wire [7:0] Y;
    ls138 smg (G1,G2A,G2B,A,B,C,Y);
    	initial
	begin
       		 $dumpfile("done");
        	 $dumpvars();
			G1=1;
			G2A=0;
			G2B=0;
			#20 C=1'b0; B=1'b0;  A=1'b0;
			#20 C=1'b0; B=1'b0;  A=1'b1;
			#20 C=1'b0; B=1'b1;  A=1'b0;
			#20 C=1'b0; B=1'b1;  A=1'b1;
			#20 C=1'b1; B=1'b0;  A=1'b0;
			#20 C=1'b1; B=1'b0;  A=1'b1;
			#20 C=1'b1; B=1'b1;  A=1'b0;
			#20 C=1'b1; B=1'b1;  A=1'b1;
			#20 G1=1'b0;
			#20 G1=1'b1;G2A=1'b0;
			#20 G1=1'b1;G2A=1'b0;G2B=1'b1;

		$finish;
    end
endmodule