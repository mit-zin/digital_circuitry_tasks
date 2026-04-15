module fp32_comp (
    input clk_i,
    input rst_i,
    input [31:0] a_i,
    input [31:0] b_i,
    output altb_o,
    output aeqb_o,
    output agtb_o,
    output unordered_o
);
    reg [3:0] flags;
    reg less;
    reg equal;
    reg greater;
    reg unord;

    always @(*) begin
        less = flags[3];
        equal = flags[2];
        greater = flags[1];
        unord = flags[0];
    end

    wire [1:0] type_a;
    wire [1:0] type_b;

    assign type_a[0] = &a_i[30:23] ? |a_i[22:0] : |a_i[30:23];
    assign type_a[1] = &a_i[30:23];
    assign type_b[0] = &b_i[30:23] ? |b_i[22:0] : |b_i[30:23];
    assign type_b[1] = &b_i[30:23];

    always @(posedge clk_i or posedge rst_i) begin
        if (rst_i) begin
            flags <= 4'b0000;
        end
        else begin
            if (type_a == 2'b11 || type_b == 2'b11)
                flags <= 4'b0001;
            else if (!(|a_i[30:0]) && !(|b_i[30:0]))
                flags <= 4'b0100;
            else if (a_i[31] ^ b_i[31]) begin
                less <= a_i[31];
                greater <= b_i[31];
                equal <= 1'b0;
                unord <= 1'b0;
            end
            else if (type_a == 2'b10 || type_b == 2'b10) begin
                case ({type_a[1], type_b[1]})
                2'b01 : begin
                    less <= !a_i[31];
                    greater <= b_i[31];
                    equal <= 1'b0;
                    unord <= 1'b0;
                end
                2'b10 : begin
                    less <= a_i[31];
                    greater <= !b_i[31];
                    equal <= 1'b0;
                    unord <= 1'b0;
                end
                2'b11 : flags <= 4'b0100;
                endcase
            end
            else if (a_i[30:23] != b_i[30:23])
                flags <= (a_i[30:23] < b_i[30:23]) ^ a_i[31] ? 4'b1000 : 4'b0010;
            else
                flags <= (a_i[22:0] < b_i[22:0]) ^ a_i[31] ? 4'b1000 : 4'b0010;
        end
    end

    assign altb_o = less;
    assign aeqb_o = equal;
    assign agtb_o = greater;
    assign unordered_o = unord;

endmodule
