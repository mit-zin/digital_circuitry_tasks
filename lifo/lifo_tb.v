`timescale 1ns/1ps

module lifo_tb();
    localparam WIDTH = 8;
    localparam DEPTH = 8;

    reg clk_i;
    reg rst_i;
    reg write_i;
    reg read_i;
    reg [WIDTH-1:0] wr_data_i;
    wire [WIDTH-1:0] rd_data_o;
    wire buf_full_o;
    wire buf_empty_o;

    lifo #(
        .WIDTH(WIDTH),
        .DEPTH(DEPTH)
    ) lifo_inst (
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
        write_i = 1'b0;
        read_i = 1'b0;

        @(posedge clk_i);
        #1;
        rst_i = 1'b0;
        @(posedge clk_i); #0.5;
        wr_data_i = 8'haa;
        write_i = 1'b1;
        @(posedge clk_i); #0.5;
        wr_data_i = 8'hbb;
        @(posedge clk_i); #0.5;
        write_i = 1'b0;

        read_i = 1'b1;
        @(posedge clk_i); #0.5;
        read_i = 1'b0;
        write_i = 1'b1;
        wr_data_i = 8'hcc;
        @(posedge clk_i); #0.5;
        wr_data_i = 8'hdd;
        @(posedge clk_i); #0.5;
        wr_data_i = 8'hee;
        #10;

        @(posedge clk_i); #0.5;
        wr_data_i = 8'hff;
        @(posedge clk_i); #0.5;
        read_i = 1'b1;
        write_i = 1'b0;
        #20;

        write_i = 1'b1;
        wr_data_i = 8'h3d;
        #0.5;
        read_i = 1'b0;
        @(posedge clk_i); #0.5;
        wr_data_i = 8'h42;
        @(posedge clk_i); #0.5;
        read_i = 1'b1;
        wr_data_i = 8'h84;
        @(posedge clk_i); #0.5;
        wr_data_i = 8'h7c;
        @(posedge clk_i); #0.5;
        rst_i = 1'b1;
        #3;
        $finish;
    end

endmodule
