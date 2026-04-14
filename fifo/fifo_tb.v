`timescale 1ns/1ps

module fifo_tb ();
    localparam WIDTH = 8;
    localparam DEPTH = 5;

    reg clk_i;
    reg rst_i;
    reg write_i;
    reg read_i;
    reg [WIDTH-1:0] wr_data_i;
    wire [WIDTH-1:0] rd_data_o;
    wire buf_full_o;
    wire buf_empty_o;

    fifo #(
        .WIDTH(WIDTH),
        .DEPTH(DEPTH)
    ) fifo_inst (
        .clk_i(clk_i),
        .rst_i(rst_i),
        .write_i(write_i),
        .read_i(read_i),
        .wr_data_i(wr_data_i),
        .rd_data_o(rd_data_o),
        .buf_full_o(buf_full_o),
        .buf_empty_o(buf_empty_o)
    );

    always begin
        clk_i = 1'b0; #1;
        clk_i = 1'b1; #1;
    end

    initial begin
        $dumpvars;
        rst_i = 1'b1;
        read_i = 1'b0;
        write_i = 1'b0;

        @(posedge clk_i);
        #1;
        rst_i = 1'b0;
        @(posedge clk_i); #0.5;
        write_i = 1'b1;
        wr_data_i = 8'h01;
        @(posedge clk_i); #0.5;
        wr_data_i = 8'h02;
        @(posedge clk_i); #0.5;
        write_i = 1'b0;
        @(posedge clk_i);
        #0.5;
        read_i = 1'b1;
        #4;
        @(posedge clk_i); #0.5;
        read_i = 1'b0;
        write_i = 1'b1;
        wr_data_i = 8'h03;
        #10;
        @(posedge clk_i); #0.5;
        wr_data_i = 8'h04;
        #1;
        read_i = 1'b1;
        #1;
        write_i = 1'b0;
        read_i = 1'b0;
        rst_i = 1'b1;
        #2;
        rst_i = 1'b0;
        @(posedge clk_i); #0.5;
        write_i = 1'b1;
        wr_data_i = 8'h05;
        #0.5;
        read_i = 1'b1;
        #3;
        $finish;
    end

endmodule
