module DE1_SoC(input CLOCK_500Hz,input [3:0] KEY_N,output [9:0] LEDR,output [6:0] HEX0_N,HEX1_N,HEX2_N,HEX3_N,HEX4_N,HEX5_N);
        reg k1=1'b1,k2=1'b1,ks=1'b1;
        reg [3:0] db=4'd0;
        wire [9:0] q; wire cout,led; wire [6:0] seg;
        wire [31:0] zq = q[2] ? 32'd250 : 32'd500;
        always @(posedge CLOCK_500Hz) begin
                k1 <= KEY_N[0]; k2 <= k1;
                if (k2 == ks) db <= 4'd0;
                else if (db == 4'd8) begin
                        db <= 4'd0; ks <= k2;
                end
                else db <= db + 4'd1;
        end
        cd4017 u1(~ks,q[3],1'b0,cout,q);
        cd4511 u2(1'b0,1'b0,q[2],q[1],seg[0],seg[1],seg[2],seg[3],seg[4],seg[5],seg[6]);
        clk_gen_o u3(CLOCK_500Hz,8'd50,zq,led);
        assign HEX0_N = ~seg;
        assign {HEX5_N,HEX4_N,HEX3_N,HEX2_N,HEX1_N} = {5{7'b1111111}};
        assign LEDR = {9'b000000000,(q[1]|q[2]) ? led : 1'b0};
endmodule
