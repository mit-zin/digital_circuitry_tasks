module search_first_one #(
    parameter WIDTH = 8,
    parameter R_WIDTH = $clog2(WIDTH+1),
    parameter DIR = 0
)(
    input clk_i,
    input resetn_i,
    input [WIDTH-1:0] data_bus_i,
    output [R_WIDTH-1:0] result_index_o
);
    wire searcher [WIDTH:0];
    wire [R_WIDTH-1:0] index [WIDTH:0];

    assign searcher[0] = 1'b0;
    assign index[0] = {R_WIDTH{1'b0}};

    genvar i;
    generate
        if (DIR) begin
            for (i = 0; i < WIDTH; i = i + 1) begin
                assign searcher[i+1] = searcher[i] || data_bus_i[WIDTH-1-i];
                assign index[i+1] = searcher[i+1] ? index[i] : i + 1;
            end
        end
        else begin
            for (i = 0; i < WIDTH; i = i + 1) begin
                assign searcher[i+1] = searcher[i] || data_bus_i[i];
                assign index[i+1] = searcher[i+1] ? index[i] : i + 1;
            end
            /*assign searcher[WIDTH] = 1'b0;
            assign number[WIDTH] = {R_WIDTH{1'b0}};

            assign searcher[0] = searcher[1] || data_bus_i[0];
            assign number[0] = searcher[0] ? number[1] : WIDTH;
            for (i = 1; i < WIDTH; i = i + 1) begin
                assign searcher[i] = searcher[i+1] || data_bus_i[i];
                assign number[i] = searcher[i] ? number[i+1] : i - 1;
            end*/
        end
    endgenerate

    reg [R_WIDTH-1:0] ind_ff;

    always @(posedge clk_i) begin
        if (!resetn_i)
            ind_ff <= {R_WIDTH{1'b0}};
        else
            ind_ff <= index[WIDTH];
    end

    assign result_index_o = ind_ff;

endmodule
