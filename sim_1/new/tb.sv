`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.02.2026 12:47:15
// Design Name: 
// Module Name: tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb_pipeline_reg();

    parameter int DW = 32;
    logic clk;
    logic rst_n;

    logic [DW-1:0] in_data, out_data;
    logic          in_valid, out_valid;
    logic          in_ready, out_ready;

   
    pipeline_reg #(DW) uut (.*);

   
    initial clk = 0;
    always #5 clk = ~clk;

   
    initial begin
        
        rst_n = 0;
        in_data = 0;
        in_valid = 0;
        out_ready = 1;
        repeat(2) @(posedge clk);
        rst_n = 1;
        @(posedge clk);

     
        $display("Starting Scenario 1: Simple Flow");
        send_packet(32'hAAAA_BBBB);
        send_packet(32'h1111_2222);
        @(posedge clk);
        in_valid = 0;

     
        $display("Starting Scenario 2: Backpressure");
        out_ready = 0; 
        send_packet(32'hDEAD_BEEF);
        
        repeat(3) @(posedge clk);
        $display("Releasing backpressure...");
        out_ready = 1; 
        
        repeat(5) @(posedge clk);
        $finish;
    end

    
    task send_packet(input [DW-1:0] data);
        in_data  = data;
        in_valid = 1;
        do begin
            @(posedge clk);
        end while (!in_ready);
        in_valid = 0;
    endtask

    initial begin
        $monitor("Time: %0t | In: %h (V:%b R:%b) | Out: %h (V:%b R:%b)", 
                 $time, in_data, in_valid, in_ready, out_data, out_valid, out_ready);
    end

endmodule