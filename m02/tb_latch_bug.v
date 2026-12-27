`timescale 1ns/1ps
module tb;
    reg [1:0] sel; reg a, b; wire y; reg exp;
    integer i, e = 0;
    latch_bug dut (.sel(sel), .a(a), .b(b), .y(y));
    initial begin
        for (i = 0; i < 16; i = i + 1) begin
            {sel, a, b} = i[3:0]; #1;
            exp = (sel == 0) ? a : (sel == 1) ? b : 1'b0;
            if (y !== exp) begin
                e = e + 1;
                $display("  sel=%0d a=%b b=%b  got %b  expected %b", sel, a, b, y, exp);
            end
        end
        if (e == 0) $display("PASS latch_bug (fixed)"); else $display("FAIL latch_bug: %0d of 16 wrong", e);
    end
endmodule
