// 6:1 mux, 4 bits wide. sel = 6 or 7 gives 0.
module mux6to1_case (
    input      [2:0] sel,
    input      [3:0] data0, data1, data2, data3, data4, data5,
    output reg [3:0] out
);
    always @(*) begin
        case (sel)
            3'd0: out = data0;
            3'd1: out = data1;
            3'd2: out = data2;
            3'd3: out = data3;
            3'd4: out = data4;
            3'd5: out = data5;
            default: out = 4'd0;   // no latch
        endcase
    end
endmodule