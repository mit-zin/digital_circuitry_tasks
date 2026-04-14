`timescale 1ns/1ps

module crossbar_tb ();
    localparam INPORT_NUM = 4;
    localparam ADDR_W = 3;
    localparam DATA_W = 8;
    localparam OUTPORT_NUM = 6;

    reg [ADDR_W-1:0] addrin_i [INPORT_NUM-1:0];
    reg [DATA_W-1:0] datain_i [INPORT_NUM-1:0];
    reg validin_i [INPORT_NUM-1:0];
    wire [DATA_W-1:0] dataout_o [OUTPORT_NUM-1:0];

    crossbar #(
        .INPORT_NUM(INPORT_NUM),
        .ADDR_W(ADDR_W),
        .DATA_W(DATA_W),
        .OUTPORT_NUM(OUTPORT_NUM)
    ) crossbar_inst (
        .addrin_i(addrin_i),
        .datain_i(datain_i),
        .validin_i(validin_i),
        .dataout_o(dataout_o)
    );

    integer i;
    initial begin
        $dumpvars;
        for (i = 0; i < INPORT_NUM; i = i + 1) begin
            datain_i[i] = i;
            validin_i[i] = 1'b1;
            addrin_i[i] = i;
        end
        #2;

        addrin_i[0] = 5;
        addrin_i[1] = 5;
        addrin_i[2] = 5;
        addrin_i[3] = 5;
        #2;

        addrin_i[0] = 5;
        addrin_i[1] = 0;
        addrin_i[2] = 3;
        addrin_i[3] = 1;
        #2;

        addrin_i[3] = 7;
        #2;

        addrin_i[0] = 0;
        addrin_i[1] = 1;
        addrin_i[2] = 2;
        addrin_i[3] = 2;
        validin_i[1] = 1'b0;
        validin_i[3] = 1'b0;
        #2;

        $finish;
    end

endmodule
