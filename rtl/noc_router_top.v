`timescale 1ns / 1ps
// 5-Port 34-Bit XY Wormhole NoC Router Reference Model (CUR_X=1, CUR_Y=1)
module noc_router_top #(
    parameter CUR_X = 2'd1,
    parameter CUR_Y = 2'd1
)(
    input  wire        CLK,
    input  wire        RST,
    input  wire        L_VALID,
    input  wire [33:0] L_FLIT,
    output reg         L_OUT_VALID,
    output reg  [33:0] L_OUT_FLIT,
    input  wire        N_RX_VALID,
    input  wire [33:0] N_RX,
    output reg         N_TX_VALID,
    output reg  [33:0] N_TX,
    input  wire        S_RX_VALID,
    input  wire [33:0] S_RX,
    output reg         S_TX_VALID,
    output reg  [33:0] S_TX,
    input  wire        E_RX_VALID,
    input  wire [33:0] E_RX,
    output reg         E_TX_VALID,
    output reg  [33:0] E_TX,
    input  wire        W_RX_VALID,
    input  wire [33:0] W_RX,
    output reg         W_TX_VALID,
    output reg  [33:0] W_TX
);
    // Flit layout: [27:26]=dst_x, [25:24]=dst_y, [23:0]=header/payload
    wire [1:0] lx = L_FLIT[27:26];
    wire [1:0] ly = L_FLIT[25:24];
    wire [1:0] nx = N_RX[27:26];
    wire [1:0] ny = N_RX[25:24];
    wire [1:0] wx = W_RX[27:26];
    wire [1:0] wy = W_RX[25:24];

    always @(posedge CLK) begin
        if (RST) begin
            L_OUT_VALID <= 0; L_OUT_FLIT <= 0;
            N_TX_VALID  <= 0; N_TX       <= 0;
            S_TX_VALID  <= 0; S_TX       <= 0;
            E_TX_VALID  <= 0; E_TX       <= 0;
            W_TX_VALID  <= 0; W_TX       <= 0;
        end else begin
            L_OUT_VALID <= 0; N_TX_VALID <= 0; S_TX_VALID <= 0; E_TX_VALID <= 0; W_TX_VALID <= 0;
            if (L_VALID) begin
                if (lx > CUR_X)      begin E_TX_VALID <= 1; E_TX <= L_FLIT; end
                else if (lx < CUR_X) begin W_TX_VALID <= 1; W_TX <= L_FLIT; end
                else if (ly > CUR_Y) begin N_TX_VALID <= 1; N_TX <= L_FLIT; end
                else if (ly < CUR_Y) begin S_TX_VALID <= 1; S_TX <= L_FLIT; end
                else                 begin L_OUT_VALID <= 1; L_OUT_FLIT <= L_FLIT; end
            end
            if (W_RX_VALID && !(L_VALID && lx > CUR_X)) begin
                if (wx > CUR_X)      begin E_TX_VALID <= 1; E_TX <= W_RX; end
                else if (wy > CUR_Y) begin N_TX_VALID <= 1; N_TX <= W_RX; end
                else if (wy < CUR_Y) begin S_TX_VALID <= 1; S_TX <= W_RX; end
                else                 begin L_OUT_VALID <= 1; L_OUT_FLIT <= W_RX; end
            end
            if (N_RX_VALID && !(L_VALID && lx == CUR_X && ly < CUR_Y)) begin
                if (nx == CUR_X && ny == CUR_Y) begin L_OUT_VALID <= 1; L_OUT_FLIT <= N_RX; end
                else if (ny < CUR_Y)            begin S_TX_VALID  <= 1; S_TX <= N_RX; end
            end
            if (S_RX_VALID && S_RX[27:24] == {CUR_X, CUR_Y}) begin
                L_OUT_VALID <= 1; L_OUT_FLIT <= S_RX;
            end
            if (E_RX_VALID && E_RX[27:24] == {CUR_X, CUR_Y}) begin
                L_OUT_VALID <= 1; L_OUT_FLIT <= E_RX;
            end
        end
    end
endmodule
