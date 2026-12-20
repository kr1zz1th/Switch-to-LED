module top(
    input [7:0] switch,
    input key, clk,
    output [15:0] pmod_io
);
    wire [3:0] but, dip_sw;

    assign but = {switch[7], switch[5], switch[2], switch[0]};
    assign dip_sw = {switch[6], switch[4], switch[3], switch[1]};
    assign pmod_io[15:8] = {8{1'b0}};
    assign pmod_io[7:0] = {dip_sw, but};
endmodule