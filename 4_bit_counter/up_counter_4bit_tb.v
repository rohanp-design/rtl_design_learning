`timescale 1ns / 1ps

module up_counter_4bit_tb;

    reg clk;
    reg rst_n;  // Active-low reset
    wire [3:0]q;
    
    
    up_counter_4bit counter(
        .clk(clk),
        .rst_n(rst_n),
        .q(q)
    );
    
    always #5 clk = ~clk; // Initiation of clock
    
    initial begin
        clk = 0;
        rst_n = 0; // Reset activated
        #10; rst_n = 1;
        
        
        #200; // Wait for the waveform to change
        $finish;
    end
    
    initial begin
        $monitor("Time = %0t ns | rst_n = %b | q = %b (%0d)", $time, rst_n, q, q);
    end
endmodule