module bingray_gen #(
    parameter WIDTH = 8
)(
    input clk_i,
    input rst_i,
    input is_binary,
    input [WIDTH-1:0] a_i,
    output [WIDTH-1:0] result_o
);

    wire [WIDTH-1:0] result_comb;

    assign result_comb[WIDTH-1] = a_i[WIDTH-1];

    genvar i;
    generate
        for (i = WIDTH - 2; i >= 0; i = i - 1)
            assign result_comb[i] = (is_binary ? a_i[i+1] : result_comb[i+1]) ^ a_i[i];
    endgenerate

    reg [WIDTH-1:0] result_ff;

    always @(posedge clk_i or posedge rst_i) begin
        if (rst_i)
            result_ff <= {WIDTH{1'b0}};
        else begin
            result_ff <= result_comb;
        end
    end

    assign result_o = result_ff;

endmodule
