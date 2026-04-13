`timescale 1ns/1ps

module count_ones_tb ();
    localparam WIDTH = 8;
    localparam R_WIDTH = $clog2(WIDTH+1);

    reg clk_i;
    reg resetn_i;
    reg [WIDTH-1:0] data_bus_i;
    wire [R_WIDTH-1:0] result_bus_o;

    count_ones #(
        .WIDTH(WIDTH)
    ) count_ones_inst (
        .clk_i(clk_i),
        .resetn_i(resetn_i),
        .data_bus_i(data_bus_i),
        .result_bus_o(result_bus_o)
    );

    always begin
        clk_i = 1'b0; #1;
        clk_i = 1'b1; #1;
    end

    initial begin
        $dumpvars;
        resetn_i = 1'b1;
        #1;
        @(negedge clk_i);
        data_bus_i = 8'b01100110;
        @(negedge clk_i);
        data_bus_i = 8'b11111111;
        @(negedge clk_i);
        data_bus_i = 8'b00000000;
        @(negedge clk_i);
        data_bus_i = 8'b10101010;
        @(posedge clk_i); #1;
        resetn_i = 1'b0;
        #4;
        $finish;
    end
endmodule
