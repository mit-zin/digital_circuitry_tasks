`timescale 1ns/1ps

module bingray_gen_tb ();
    localparam WIDTH = 5;

    reg clk_i;
    reg rst_i;
    reg is_binary;
    reg [WIDTH-1:0] a_i;
    wire [WIDTH-1:0] result_o;

    bingray_gen #(
        .WIDTH(WIDTH)
    ) bingray_gen_inst (
        .clk_i(clk_i),
        .rst_i(rst_i),
        .is_binary(is_binary),
        .a_i(a_i),
        .result_o(result_o)
    );

    always begin
        clk_i = 1'b0; #1;
        clk_i = 1'b1; #1;
    end

    initial begin
        $dumpvars;
        #1.5;
        rst_i = 1'b1;
        #2;
        rst_i = 1'b0;
        @(negedge clk_i); #0.5;
        is_binary = 1'b1;
        a_i = 5'b10100;
        @(posedge clk_i); #0.5;
        a_i = 5'b01001;
        @(posedge clk_i); #0.5;
        a_i = 5'b11111;
        #6;
        @(posedge clk_i); #0.5;
        is_binary = 1'b0;
        a_i = 5'b11110;
        @(posedge clk_i); #0.5;
        a_i = 5'b1101;
        @(posedge clk_i); #0.5;
        a_i = 5'b10000;
        #5;
        rst_i = 1'b1;
        #2;
        $finish;
    end

endmodule
