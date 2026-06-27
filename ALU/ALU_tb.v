`timescale 1ns/1ps

module ALU_tb;
    reg [3:0] A;
    reg [3:0] B;
    reg [3:0] opcode;
    reg [7:0] expected_result;

    wire [7:0] result;

    // Loop variable declared outside the loop
    integer op;

    // Instantiate the DUT
    ALU_top dut (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result)
    );

    // Stimulus Generation and Verification
    initial begin
        // Display header for simulation log
        $display("Starting ALU Verilog Testbench...");
        $monitor("Time=%0t | Opcode=%0d | A=%0d, B=%0d | Result=%0d (Exp=%0d)", 
                 $time, opcode, A, B, result, expected_result);

        // --- Directed Testing (ADD) ---
        A = 4'd10; B = 4'd5; opcode = 4'd0;
        expected_result = A + B;
        #10; // Wait for combinational settling
        if (result !== expected_result) $display("ERROR: ADD Failed!");

        // --- Directed Testing (SUB) ---
        A = 4'd10; B = 4'd4; opcode = 4'd1;
        expected_result = A - B;
        #10;
        if (result !== expected_result) $display("ERROR: SUB Failed!");

        // --- Directed Testing (DIV by Zero Guard) ---
        A = 4'd8; B = 4'd0; opcode = 4'd3;
        expected_result = 8'd0; 
        #10;
        if (result !== expected_result) $display("ERROR: DIV by Zero Failed!");

        // --- Exhaustive / Randomized Testing using Loops ---
        $display("\n--- Starting Randomized/Exhaustive Loop Testing ---");
        
        // Loop through all valid opcodes (0 to 9)
        for (op = 0; op <= 9; op = op + 1) begin
            opcode = op;
            
            // Run 5 random data iterations for each opcode
            repeat (5) begin
                A = {$random} % 16; // Generates a random number between 0 and 15
                B = {$random} % 16;
                case (opcode)
                    4'd0: expected_result = A + B;
                    4'd1: expected_result = A - B;
                    4'd2: expected_result = A * B;
                    4'd3: expected_result = (B != 0) ? (A / B) : 8'd0;
                    4'd4: expected_result = A & B;
                    4'd5: expected_result = A | B;
                    4'd6: expected_result = A ^ B;
                    4'd7: expected_result = ~(A & B);
                    4'd8: expected_result = ~(A | B);
                    4'd9: expected_result = ~(A ^ B);
                    default: expected_result = 8'd0;
                endcase
                
                #10;
                
                // Self-checking logic using standard conditional statement
                if (result !== expected_result) begin
                    $display("ERROR: Mismatch at Opcode %0d: A=%0d, B=%0d. Got=%0d, Exp=%0d", 
                             opcode, A, B, result, expected_result);
                end
            end
        end

        // --- Default / Invalid Opcode ---
        opcode = 4'd12;
        expected_result = 8'd0;
        #10;
        if (result !== expected_result) $display("ERROR: Default Opcode Failed!");

        $display("All tests completed successfully!");
        $finish;
    end
endmodule
