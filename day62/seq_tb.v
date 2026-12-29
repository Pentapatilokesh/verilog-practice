
module seq_tb;
reg clk,rst,din;
wire y;

seq dut(y,clk,rst,din);

initial begin

{clk,rst,din} = 0;

end

always #5 clk = ~clk;


task reset;
begin
@(negedge clk);

rst = 1'b1;

@(negedge clk);
rst = 1'b0;
end 
endtask


task in(input i);

begin
din = i;

@(negedge clk);

end
endtask


initial begin

reset;
in(1'b1);
in(1'b0);
in(1'b1);
in(1'b1);
in(1'b0);
in(1'b1);
in(1'b1);

in(1'b1);
in(1'b0);
$finish;
end

endmodule
