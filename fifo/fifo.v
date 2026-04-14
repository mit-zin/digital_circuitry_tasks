module fifo #(
    parameter WIDTH = 8,
    parameter DEPTH = 8
)(
    input clk_i,
    input rst_i,
    input write_i,
    input read_i,
    input [WIDTH-1:0] wr_data_i,
    output [WIDTH-1:0] rd_data_o,
    output buf_full_o,
    output buf_empty_o
);
    reg [WIDTH-1:0] buffer [DEPTH-1:0];

    localparam PTR_WIDTH = $clog2(DEPTH + 1);

    reg [PTR_WIDTH-1:0] pointer_1;
    reg [PTR_WIDTH-1:0] pointer_2;
    reg [PTR_WIDTH-1:0] count;

    assign buf_full_o = count == DEPTH;
    assign buf_empty_o = count == 0;

    integer i;

    always @(posedge clk_i) begin
        if (rst_i) begin
            pointer_1 <= 0;
            pointer_2 <= 0;
            count <= 0;
        end
        else begin
            if (write_i && (!buf_full_o || read_i)) begin
                buffer[pointer_1] <= wr_data_i;
                pointer_1 <= (pointer_1 == DEPTH - 1) ? 0 : pointer_1 + 1;
                count <= (read_i && !buf_empty_o) ? count : count + 1;
            end
            /*for (i = 0; i < pointer; i = i + 1)
                buffer[i+1] <= buffer[i];
            buffer[0] <= wr_data_i;
            pointer <= pointer + 1;*/
            if (read_i && !buf_empty_o) begin
                pointer_2 <= (pointer_2 == DEPTH - 1) ? 0 : pointer_2 + 1;
                count <= write_i ? count : count - 1;
            end
        end
    end

    assign rd_data_o = buffer[pointer_2];

endmodule
