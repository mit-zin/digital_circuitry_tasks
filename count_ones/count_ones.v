module count_ones #(
    parameter WIDTH = 8,
    parameter R_WIDTH = $clog2(WIDTH+1)
)(
    input clk_i,
    input resetn_i,
    input [WIDTH-1:0] data_bus_i,
    output [R_WIDTH-1:0] result_bus_o
);
    wire [R_WIDTH-1:0] counter [WIDTH:0];

    assign counter[0] = {R_WIDTH{1'b0}};
    genvar i;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin
            assign counter[i+1] = data_bus_i[i] ? counter[i] + 1 : counter[i];
        end
    endgenerate

    reg [R_WIDTH-1:0] number;

    always @(posedge clk_i) begin
        if (!resetn_i)
            number <= {R_WIDTH{1'b0}};
        else
            number <= counter[WIDTH];
    end

    assign result_bus_o = number;

endmodule
