`timescale 1ns/1ps

module front_detector_tb ();
    reg clk_i;
    reg rst_i;
    reg signal_i;
    wire [1:0] detect_o;

    front_detector front_det_inst (
        .clk_i(clk_i),
        .rst_i(rst_i),
        .signal_i(signal_i),
        .detect_o(detect_o)
    );

    always begin
        clk_i = 1'b0; #1;
        clk_i = 1'b1; #1;
    end

    initial begin
        $dumpvars;
        rst_i = 0;
        @(negedge clk_i);
        signal_i = 1'b1;
        #4;
        signal_i = 1'b0;
        #2;
        signal_i = 1'b1;
        #4;
        signal_i = 1'b0;
        #0.5;
        signal_i = 1'b1;
        #3.5;
        signal_i = 1'b0;
        rst_i = 1;
        #2;
        $finish;
    end

endmodule
