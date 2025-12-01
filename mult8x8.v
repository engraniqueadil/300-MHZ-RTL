`default_nettype none

module mult8x8_300mhz (
    input  wire        clk,
    input  wire        rst_n,
    input  wire [7:0]  a,
    input  wire [7:0]  b,
    output reg  [15:0] y
);

    // Stage 1: register inputs
    reg [7:0] a_r, b_r;
    always @(posedge clk) begin
        if(!rst_n) begin
            a_r <= 0;
            b_r <= 0;
        end else begin
            a_r <= a;
            b_r <= b;
        end
    end

    // Stage 2: partial products
    wire [11:0] pp_low, pp_high_shifted;
    reg  [11:0] pp_low_r, pp_high_shifted_r;

    assign pp_low = a_r[3:0] * b_r;
    assign pp_high_shifted = {a_r[7:4] * b_r, 4'b0};

    always @(posedge clk) begin
        if(!rst_n) begin
            pp_low_r          <= 0;
            pp_high_shifted_r <= 0;
        end else begin
            pp_low_r          <= pp_low;
            pp_high_shifted_r <= pp_high_shifted;
        end
    end

    // Stage 3: sum partial products → final output
    always @(posedge clk) begin
        if(!rst_n)
            y <= 0;
        else
            y <= pp_low_r + pp_high_shifted_r;
    end

endmodule

`default_nettype wire

