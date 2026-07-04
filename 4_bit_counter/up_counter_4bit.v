`timescale 1ns / 1ps

module up_counter_4bit(
    input clk,
    input rst_n,
    output reg [3:0]q
    );
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            q <= 4'b0000;
        end else begin
            q <= q + 4'd1; // Increment count by 1 on every clock edge
        end
    end
endmodule