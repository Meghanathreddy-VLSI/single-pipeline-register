`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.02.2026 12:46:00
// Design Name: 
// Module Name: pipeline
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


module pipeline_reg #(
    parameter int DATA_WIDTH = 32
)(
    input  logic                  clk,
    input  logic                  rst_n,

    
    input  logic [DATA_WIDTH-1:0] in_data,
    input  logic                  in_valid,
    output logic                  in_ready,

   
    output logic [DATA_WIDTH-1:0] out_data,
    output logic                  out_valid,
    input  logic                  out_ready
);

    
    logic [DATA_WIDTH-1:0] data_reg;
    logic                  full_reg;

    
    assign in_ready = !full_reg || out_ready;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            data_reg  <= '0;
            full_reg  <= 1'b0;
        end else begin
            if (in_ready) begin
                if (in_valid) begin
                    data_reg <= in_data;
                    full_reg <= 1'b1;
                end else if (out_ready) begin
                    
                    full_reg <= 1'b0;
                end
            end
        end
    end

    assign out_data  = data_reg;
    assign out_valid = full_reg;

endmodule