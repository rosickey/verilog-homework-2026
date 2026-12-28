module CD4017(CP, MR, Q);
input CP;
input MR;
output reg [9:0] Q;

always @(posedge CP or posedge MR) begin
    if(MR) begin
        Q <= 10'b0000000001;
    end
    else begin
        Q <= {Q[8:0], Q[9]};
    end
end

endmodule
