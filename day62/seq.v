// sequence 1011011 overlapping melay
module seq(output  y,input clk,rst,din);

parameter s0 = 3'b000,
          s1 = 3'b001,
		  s2 = 3'b010,
		  s3 = 3'b011,
		  s4 = 3'b100,
		  s5 = 3'b101,
		  s6 = 3'b110;
		  
reg [2:0]ps,ns;
always@(posedge clk)
begin

if(rst)
ps <= s0;
else 
ps <=ns; 

end

always@(*)
begin
ns = s0;
case (ps)

s0 : ns = din?s1:s0;
s1  : ns = din?s1:s2;
s2  : ns = din?s3:s0;
s3  : ns = din?s4:s2;
s4  : ns = din?s1:s5;
s5  : ns = din?s6:s0;
s6  : ns = din?s4:s2;


endcase

end

assign y = (ps == s6 )? (din ?1'b1:1'b0):1'b0;

endmodule
