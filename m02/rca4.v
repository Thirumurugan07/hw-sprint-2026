// 4-bit ripple-carry adder built from full adders (do not use + here).

module full_adder (
    input  wire a, b, cin,
    output wire sum, cout
);
    assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (cin & (a ^ b));

endmodule

module rca4 (
    input  wire [3:0] a, b,
    input  wire       cin,
    output wire [3:0] sum,
    output wire       cout
);
    // TODO: four full_adder instances, carry chained from bit 0 to bit 3
endmodule
