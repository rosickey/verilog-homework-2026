// 240210117 乐奕子豪  HW06 : 74LS138 3-8 译码器
// E1 高有效, E2/E3 低有效; A2 为最高位; Y0~Y7 低有效
module ls138(A0, A1, A2, E1, E2, E3, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);
    input  A0, A1, A2;
    input  E1, E2, E3;
    output Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;

    reg Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;
    reg [5:0] ctrl;

    always @(*) begin
        ctrl = {E1, E2, E3, A2, A1, A0};
        case (ctrl)
            6'b100000: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b0111_1111;
            6'b100001: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1011_1111;
            6'b100010: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1101_1111;
            6'b100011: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1110_1111;
            6'b100100: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1111_0111;
            6'b100101: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1111_1011;
            6'b100110: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1111_1101;
            6'b100111: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1111_1110;
            default:   {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1111_1111;
        endcase
    end
endmodule
