`timescale 1ns/1ps
module tb;
    reg [3:0] d; reg [1:0] sel; wire ya, yb;
    integer i, ea = 0, eb = 0;
    mux4_assign u_a (.d(d), .sel(sel), .y(ya));
    mux4_always u_b (.d(d), .sel(sel), .y(yb));
    initial begin
        for (i = 0; i < 64; i = i + 1) begin
            {sel, d} = i[5:0]; #1;
            if (ya !== d[sel]) ea = ea + 1;
            if (yb !== d[sel]) eb = eb + 1;
        end
        if (ea == 0) $display("PASS mux4_assign"); else $display("FAIL mux4_assign: %0d of 64 wrong", ea);
        if (eb == 0) $display("PASS mux4_always"); else $display("FAIL mux4_always: %0d of 64 wrong", eb);
    end
endmodule
