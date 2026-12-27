// 2:1 mux: sel=0 -> a, sel=1 -> b

// Version 1: assign
module mux2to1_assign (
    input  a, b, sel,
    output out
);
    assign out = sel ? b : a;
endmodule

// Version 2: always @(*)
module mux2to1_always (
    input  a, b, sel,
    output reg out
);
    always @(*) begin
        if (sel)
            out = b;
        else
            out = a;
    end
endmodule