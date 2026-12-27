`timescale 1ns/1ps
module tb;
    reg en; reg [2:0] a; wire [7:0] y; reg [7:0] exp;
    integer i, e = 0;
    decoder3to8 dut (.en(en), .a(a), .y(y));
    initial begin
        // Counts down so that en=0 follows en=1: a latch would hold the old value.
        for (i = 15; i >= 0; i = i - 1) begin
            {en, a} = i[3:0]; #1;
            exp = en ? (8'd1 << a) : 8'd0;
            if (y !== exp) begin
                e = e + 1;
                $display("  en=%b a=%0d  got %b  expected %b", en, a, y, exp);
            end
        end
        if (e == 0) $display("PASS decoder3to8"); else $display("FAIL decoder3to8: %0d of 16 wrong", e);
    end
endmodule
