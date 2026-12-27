// This module is WRONG on purpose: it infers a latch.
// 1. Run "make latch" and read the failures.
// 2. Say which path leaves y unassigned.
// 3. Fix it. Expected: y=a when sel=0, y=b when sel=1, y=0 otherwise.

module latch_bug (
    input  wire [1:0] sel,
    input  wire       a, b,
    output reg        y
);
    always @(*) begin
        case (sel)
            2'd0: y = a;
            2'd1: y = b;
        endcase
        default: y = 1'b0;
    end
endmodule
