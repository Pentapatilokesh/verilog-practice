
module div3_fsm_tb;
reg clk,rst,din;
wire y;

div3_fsm  dut(y,clk,rst,din);


initial begin

{clk,rst,din} =0;

end


initial 
begin

forever 
#5 clk = ~clk;


end




task reset;
begin

@(negedge clk);
rst = 1'b1;
@(negedge clk);
rst = 1'b0;

end
endtask

task stimulus(input i);
begin
@(negedge clk);
din = i;
$display("din = %b y = %b",din,y);

end

endtask



initial begin

reset;
stimulus(1'b0);
stimulus(1'b1);
stimulus(1'b0);
stimulus(1'b1);
stimulus(1'b1);
stimulus(1'b1);
stimulus(1'b0);


$finish;
end

endmodule
