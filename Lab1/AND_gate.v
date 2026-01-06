//AND gate using Structural modeling
module and_gate_s(a,b,y);
input a,b;
output y;

and(y,a,b);
                
endmodule

//AND gate using data flow modeling
module and_gate_d(a,b,y);
input a,b;
output y;

assign y = a & b;
                
endmodule

//AND gate using behavioural modeling
module AND_gate_b(a,b,y);
input a,b;
output y;

always @ (a,b)
y = a & b;
                
endmodule
