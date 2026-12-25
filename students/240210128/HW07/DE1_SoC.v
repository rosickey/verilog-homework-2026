module DE1_SoC(CLOCK_500Hz,KEY_N,LEDR,HEX0_N);
input CLOCK_500Hz;
input [3:0] KEY_N;
output [9:0] LEDR;
output [6:0] HEX0_N;
reg [9:0] div1,div2;
reg led1,led2;
reg [3:0] state;
reg [7:0] key;
reg pressed;
initial begin
    state=0;
    key=8'hFF;
    pressed=0;
    div1=0;
    div2=0;
    led1=0;
    led2=0;
end
always @(posedge CLOCK_500Hz) begin
    key <= {key[6:0],KEY_N[0]};
    if(key==0 && !pressed) begin
        pressed<=1;
        if(state==2) state<=0;
        else state<=state+1;
    end
    if(key==8'hFF) pressed<=0;
end
always @(posedge CLOCK_500Hz) begin
    if(div1==249) begin
        div1<=0;
        led1<=~led1;
    end else div1<=div1+1;

    if(div2==124) begin
        div2<=0;
        led2<=~led2;
    end else div2<=div2+1;
end
wire a,b,c,d,e,f,g;
cd4511 u1(1'b0,1'b0,state[1],state[0],a,b,c,d,e,f,g);
assign HEX0_N=~{g,f,e,d,c,b,a};
assign LEDR={9'b0,(state==1)?led1:(state==2)?led2:1'b0};
endmodule