
module div3_fsm(output reg y,input clk,rst,din);

parameter r0 = 2'b00;
parameter r1 = 2'b01;
parameter r2 = 2'b10;

reg [1:0]ps,ns;


always@(posedge clk)begin

if(rst)
ps <= r0;
else 
ps <=ns;

end


always@(*)
begin
ns = r0;
case(ps)

r0 : begin
     ns = din?r1:r0;
     
	 end
r1 : begin
     ns = din?r0:r2;
	 
	

    end

r2 : begin
     ns = din?r2:r1;
	 


     end
endcase
end 


always@(*)
begin
y= 0;

case (ps)

r0: y = din?1'b0:1'b1;
r1: y = din?1'b1:1'b0;

r2: y = 0;

endcase
end

endmodule
