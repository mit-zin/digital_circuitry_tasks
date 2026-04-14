module round_robin #(
    parameter N = 8
)(
    input clk_i,
    input rst_i,
    input [N-1:0] request_i,
    output [N-1:0] grant_o,
    input serviced_i
);
    //reg [Nrequest
    reg [N-1:0] searcher;
    //reg [$clog2(N + 1)-1:0] pointer;

    integer i;
    always @(*) begin
        if (!searcher)
            searcher = request_i & (~request_i + 1);
        for (i = 1; i < N; i = i + 1) begin
            case ({searcher[i-1], searcher[i+1]})
            2'b00 : searcher[i] = 1'b0;
            2'b01 : searcher[i] = request_i[i];
            2'b10 : searcher[i] = request_i[i-1] ? 1'b0 : 1'b1;
            2'b11 : searcher[i] = 1'b1;
            searcher[i] = (!searcher[i-1] && searcher[i+1]) ? request_i[i] : searcher[i-1] && !request_i[i-1];
            /*searcher[i] = (request_i == (1 << (i - 1))) ?
                1'b0 : (|searcher) ? !request_i[i] && searcher[i-1] : request_i[i] ^ searcher[i-1];*/
        end
        /*searcher[0] = (request_i == {1'b1, {N-1{1'b0}}}) ? 1'b0 : (|searcher) ?
            !request_i[0] && searcher[N-1] : request_i[0] ^ searcher[N-1];*/
        searcher[0] = searcher[0] ? request_i[0] : searcher[N-1] && !request_i[N-1];
    end


    assign grant_o = searcher & request_i;

    always @(posedge clk_i) begin
        if (rst_i)
            searcher <= {N{1'b0}};
        else if (serviced_i)
            searcher <= {searcher[N-2:0], searcher[N-1]};//searcher & ~(searcher & request_i);
    end

endmodule
