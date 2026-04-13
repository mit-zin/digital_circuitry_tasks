`timescale 1ns/1ps

module search_first_one_tb ();
    localparam WIDTH = 8;
    localparam R_WIDTH = $clog2(WIDTH + 1);

    reg clk_i;
    reg resetn_i;
    reg [WIDTH-1:0] data_bus_i;
    wire [R_WIDTH-1:0] result_index_o_lsb;
    wire [R_WIDTH-1:0] result_index_o_msb;

    search_first_one #(
        .WIDTH(WIDTH),
        .DIR(0)
    ) sercher_lsb_inst (
        .clk_i(clk_i),
        .resetn_i(resetn_i),
        .data_bus_i(data_bus_i),
        .result_index_o(result_index_o_lsb)
    );

    search_first_one #(
        .WIDTH(WIDTH),
        .DIR(1)
    ) searcher_msb_inst (
        .clk_i(clk_i),
        .resetn_i(resetn_i),
        .data_bus_i(data_bus_i),
        .result_index_o(result_index_o_msb)
    );

    always begin
        clk_i = 1'b0; #1;
        clk_i = 1'b1; #1;
    end

    initial begin
        $dumpvars;
        resetn_i = 1'b1;
        @(negedge clk_i);
        data_bus_i = 8'b11111111;
        @(negedge clk_i);
        data_bus_i = 8'b01011010;
        @(negedge clk_i);
        data_bus_i = 8'b00010000;
        @(negedge clk_i);
        data_bus_i = 8'b00000000;
        #4;
        @(negedge clk_i);
        resetn_i = 1'b0;
        #4;
        $finish;
    end

endmodule
