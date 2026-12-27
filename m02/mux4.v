// 4:1 mux, written twice. sel=0 -> d[0] ... sel=3 -> d[3]

module mux4_assign (
    input  wire [3:0] d,
    input  wire [1:0] sel,
    output wire       y
);
    assign y = d[sel];
endmodule

module mux4_always (
    input  wire [3:0] d,
    input  wire [1:0] sel,
    output reg        y
);
    always @(*) begin
        case (sel)
            2'd0: y = d[0];
            2'd1: y = d[1];
            2'd2: y = d[2];
            2'd3: y = d[3];
            default: y = 1'bx;   // no latch
        endcase
    end
    // TODO: always @(*) with a case statement
endmodule
