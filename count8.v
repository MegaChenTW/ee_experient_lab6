module count8(rst, clk, tdc);
input rst, clk;
output tdc;
reg [2:0] count;
always @(posedge clk)
	if(rst)
	count <= 3'd0;
	else
	count <= count +3'd1;
assign tdc = &count;
endmodule