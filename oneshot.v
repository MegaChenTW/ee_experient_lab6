module oneshot (clk, clk_i, s);
	input clk;
	input clk_i;
	output reg s;
	
	reg [1:0] cs, ns;
	
	always @(posedge clk) begin
		cs <= ns;
	end
	
	always @(cs or clk_i) begin
		case (cs)
			2'b00: ns = (clk_i) ? 2'b01 : 2'b00;
			2'b01: ns = 2'b10;
			2'b10: ns = (clk_i) ? 2'b10 : 2'b00;
			default: ns = 2'b00;
		endcase
	end
	
	always @(cs) begin
		case (cs)
			2'b00: s = 1'b0;
			2'b01: s = 1'b1;
			2'b10: s = 1'b0;
			default: s = 1'b0;
		endcase
	end

endmodule