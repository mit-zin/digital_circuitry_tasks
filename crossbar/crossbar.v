module crossbar #(
    parameter INPORT_NUM = 4,
    parameter ADDR_W = 3,
    parameter DATA_W = 8,
    parameter OUTPORT_NUM = 6
)(
    input [ADDR_W-1:0] addrin_i [INPORT_NUM-1:0],
    input [DATA_W-1:0] datain_i [INPORT_NUM-1:0],
    input validin_i [INPORT_NUM-1:0],
    output [DATA_W-1:0] dataout_o [OUTPORT_NUM-1:0]
);
    reg [DATA_W-1:0] dataout [OUTPORT_NUM-1:0];
    reg is_free [OUTPORT_NUM-1:0];

    integer i, j;
    always @(*) begin
        for (j = 0; j < OUTPORT_NUM; j = j + 1) begin
            dataout[j] = {DATA_W{1'b0}};
            is_free[j] = 1'b0;
        end

        for (i = INPORT_NUM - 1; i >= 0; i = i - 1) begin
            if (validin_i[i] && addrin_i[i] < OUTPORT_NUM) begin
                dataout[addrin_i[i]] = is_free[addrin_i[i]] ? dataout[addrin_i[i]] : datain_i[i];
                is_free[addrin_i[i]] = 1'b1;
            end
        end
    end

    genvar k;
    generate
        for (k = 0; k < OUTPORT_NUM; k = k + 1) begin
            assign dataout_o[k] = dataout[k];
        end
    endgenerate

endmodule
