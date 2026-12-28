module cd4017(cp,mr,q0,q1,q2);
input cp,mr;
output q0,q1,q2;
reg q0,q1,q2;
initial {q0,q1,q2}=3'b100;
always @(posedge cp or posedge mr)
if(mr) {q0,q1,q2}=3'b100;
else if(q0) {q0,q1,q2}=3'b010;
else if(q1) {q0,q1,q2}=3'b001;
else {q0,q1,q2}=3'b100;
endmodule
