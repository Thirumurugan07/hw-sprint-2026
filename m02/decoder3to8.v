// 3:8 decoder with enable. en=0 -> y=0. en=1 -> only bit y[a] is 1.

module decoder3to8 (
    input  wire       en,
    input  wire [2:0] a,
    output reg  [7:0] y
);
    // TODO: always @(*). Give y a default value on the first line.
    always @(*) begin
    y = 8'b00000000;          // default: all off
    if (en) begin
        case (a)
            3'd0: y = 8'b00000001;
            3'd1: y = 8'b00000010;
            3'd2: y = 8'b00000100;
            3'd3: y = 8'b00001000;
            3'd4: y = 8'b00010000;
            3'd5: y = 8'b00100000;
            3'd6: y = 8'b01000000;
            // add 3'd2 to 3'd6 here
            3'd7: y = 8'b10000000;
        endcase
    end
    else begin
        y = 8'b00000000;      // en=0 -> all off
    end
end

endmodule

