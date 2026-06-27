module ALU_top (
	input  wire [3:0] A,       // 4-bit operand A
	input  wire [3:0] B,       // 4-bit operand B
	input  wire [3:0] opcode,  // 2-bit operation selector
	output reg  [7:0] result   // 8-bit output result
);

    // Combinational logic for the ALU operations
	always @(*) begin
		case (opcode)
			4'd0: result = A + B; // ADD
			4'd1: result = A - B; // SUB
			4'd2: result = A * B; // MULT
			4'd3: result = (B != 0) ? (A / B) : 8'd0; // DIV
			4'd4: result = A & B; // AND
			4'd5: result = A | B; // OR
			4'd6: result = A ^ B; // XOR
			4'd7: result = ~(A & B); // NAND
			4'd8: result = ~(A | B); // NOR
			4'd9: result = ~(A ^ B); // XNOR
			default: result = 8'd0;
		endcase
	end
endmodule
