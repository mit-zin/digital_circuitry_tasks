`timescale 1ns/1ps

module fp32_comp_tb ();

    reg clk_i;
    reg rst_i;
    reg [31:0] a_i;
    reg [31:0] b_i;
    wire altb_o;
    wire aeqb_o;
    wire agtb_o;
    wire unordered_o;

    fp32_comp fp32_comp_inst(
        .clk_i(clk_i),
        .rst_i(rst_i),
        .a_i(a_i),
        .b_i(b_i),
        .altb_o(altb_o),
        .aeqb_o(aeqb_o),
        .agtb_o(agtb_o),
        .unordered_o(unordered_o)
    );

    always begin
        clk_i = 1'b0; #1;
        clk_i = 1'b1; #1;
    end

    initial begin
        $dumpvars;
        rst_i = 1'b1;
        a_i = 0;
        b_i = 0;
        #2;
        rst_i = 1'b0;

        #2;
        a_i = 32'h4864be80;
        b_i = 32'h42f60000;
        #2;
        a_i = 32'h7fc00000;
        b_i = 32'h42f60000;
        #2;
        a_i = 32'hff800000;
        b_i = 32'h7f800000;
        #2;
        a_i = 0;
        b_i = 32'h80000000;
        #2;
        a_i = {1'b0, 8'hff, {23{1'b0}}};
        b_i = {1'b0, 8'hff, {23{1'b0}}};
        #2;
        a_i = {1'b1, 8'hff, {23{1'b0}}};
        #2;
        a_i = {1'b1, 8'h0f, {23{1'b0}}};
        #2;
        a_i = {1'b0, 8'h00, {23{1'b1}}};
        #2;
        b_i = {1'b1, 8'h00, {23{1'b1}}};
        #2;
        b_i = {1'b0, 8'h0f, {23{1'b0}}};
        #2;
        a_i = {1'b0, 8'h0e, {23{1'b0}}};
        #2;
        a_i = {1'b0, 8'h0f, {23{1'b0}}};
        #2;
        a_i = {1'b0, 8'h0f, {23{1'b1}}};
        #2;
        rst_i = 1'b1;
        #2;

        $finish;
    end

endmodule
