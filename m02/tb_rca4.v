`timescale 1ns/1ps
module tb;
    reg [3:0] a, b; reg cin; wire [3:0] sum; wire cout; reg [4:0] exp;
    integer i, e = 0;
    rca4 dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));
    initial begin
        for (i = 0; i < 512; i = i + 1) begin
            {cin, a, b} = i[8:0]; #1;
            exp = a + b + cin;
            if ({cout, sum} !== exp) begin
                e = e + 1;
                if (e <= 5) $display("  %0d + %0d + %0d  got %b  expected %b", a, b, cin, {cout, sum}, exp);
            end
        end
        if (e == 0) $display("PASS rca4"); else $display("FAIL rca4: %0d of 512 wrong", e);
    end
endmodule
