`timescale 1ns/1ps

module round_robin_tb();
    localparam N = 8;

    reg clk_i;
    reg rst_i;
    reg [N-1:0] request_i;
    wire [N-1:0] grant_o;
    reg serviced_i;

    round_robin #(
        .N(N)
    ) round_robin_inst (
        .clk_i(clk_i),
        .rst_i(rst_i),
        .request_i(request_i),
        .grant_o(grant_o),
        .serviced_i(serviced_i)
    );

    always begin
        clk_i = 1'b0; #1;
        clk_i = 1'b1; #1;
    end

    initial begin
        $dumpvars;
        request_i = 0;
        serviced_i = 1'b0;
        rst_i = 1'b1;
        #2;
        rst_i = 1'b0;

        @(posedge clk_i);
        #0.5;
        request_i = 8'b00010000;
        #2;
        request_i = 0;
        #2;
        request_i = 8'b10011000;
        #2;
        serviced_i = 1'b1;
        #8;
        request_i = 8'b01000001;
        #4;
        request_i = 8'b10101010;
        #2;
        serviced_i = 1'b0;
        #2;
        rst_i = 1'b1;
        #2;
        rst_i = 1'b0;
        serviced_i = 1'b1;
        #4;

        $finish;
    end

endmodule
