module fibonacci;


integer i,n,p;
initial begin 
n=0;
p=1;
end

initial begin
for(i=0;i<10;i=i+1)begin
$display("%0d",n);
n= n+p;
p= n-p;
end


end



endmodule
