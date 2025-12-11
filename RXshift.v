module RXshift(rst,rxd,clk,en,ready,Dout);
input rst,rxd,en,clk,ready;
output reg [7:0] Dout;
reg [7:0] Data;
wire [7:0] nData;

always @(posedge clk) begin
	if(rst)
	Data <= 8'd0;
	else
	Data <= nData;
	if(ready)
		Dout <= Data;
end
assign nData = (en)? {rxd,Data[7:1]} :Data;
//assign Dout=(rdc)? Data: Dout; //Latch Received Data
endmodule
