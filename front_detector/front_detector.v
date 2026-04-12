module front_detector (
    input clk_i,
    input rst_i,
    input signal_i,
    output [1:0] detect_o
);
    reg [1:0] detect;
    reg front_detected;

    always @(signal_i) begin
        front_detected = 1'b1;
    end

    always @(posedge clk_i) begin
        if (rst_i) begin
            detect <= 2'b00;
            front_detected <= 1'b0;
        end
        else if (front_detected) begin
            detect <= signal_i ? 2'b01 : 2'b10;
            front_detected <= 1'b0;
        end
        else
            detect <= 2'b00;
    end

    assign detect_o = detect;

endmodule
