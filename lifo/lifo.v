module lifo #(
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
    reg [$clog2(DEPTH + 1)-1:0] pointer;  // кол-во элементов в буффере

    assign buf_full_o = pointer == DEPTH;
    assign buf_empty_o = pointer == 0;

    always @(posedge clk_i) begin
        if (rst_i)
            pointer <= 0;
        else begin
            if (write_i && (!buf_full_o || read_i)) begin
                if (read_i && !buf_empty_o)
                    buffer[pointer-1] <= wr_data_i;
                else begin
                    buffer[pointer] <= wr_data_i;
                    pointer <= pointer + 1;
                end
            end
            if (read_i && !buf_empty_o)
                pointer <= write_i ? pointer : pointer - 1;
        end
    end

    assign rd_data_o = pointer ? buffer[pointer-1] : buffer[pointer];

endmodule
