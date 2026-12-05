`timescale 1ns / 1ps
module tb_noc_router;
    reg CLK = 0, RST = 1;
    reg L_VALID = 0, N_RX_VALID = 0, S_RX_VALID = 0, E_RX_VALID = 0, W_RX_VALID = 0;
    reg [33:0] L_FLIT = 0, N_RX = 0, S_RX = 0, E_RX = 0, W_RX = 0;
    wire L_OUT_VALID, N_TX_VALID, S_TX_VALID, E_TX_VALID, W_TX_VALID;
    wire [33:0] L_OUT_FLIT, N_TX, S_TX, E_TX, W_TX;

    always #2.5 CLK = ~CLK;

    noc_router_top u_dut (
        .CLK(CLK), .RST(RST),
        .L_VALID(L_VALID), .L_FLIT(L_FLIT), .L_OUT_VALID(L_OUT_VALID), .L_OUT_FLIT(L_OUT_FLIT),
        .N_RX_VALID(N_RX_VALID), .N_RX(N_RX), .N_TX_VALID(N_TX_VALID), .N_TX(N_TX),
        .S_RX_VALID(S_RX_VALID), .S_RX(S_RX), .S_TX_VALID(S_TX_VALID), .S_TX(S_TX),
        .E_RX_VALID(E_RX_VALID), .E_RX(E_RX), .E_TX_VALID(E_TX_VALID), .E_TX(E_TX),
        .W_RX_VALID(W_RX_VALID), .W_RX(W_RX), .W_TX_VALID(W_TX_VALID), .W_TX(W_TX)
    );

    integer pass_cnt = 0, fail_cnt = 0;
    initial begin
        #12 RST = 0;
        // 1. Route Local -> East (dst=2,1)
        @(negedge CLK); L_VALID = 1; L_FLIT = {6'd0, 2'd2, 2'd1, 24'h112233};
        @(posedge CLK); #1;
        if (E_TX_VALID && E_TX[23:0] == 24'h112233) pass_cnt = pass_cnt + 1; else fail_cnt = fail_cnt + 1;

        // 2. Route West -> Local Eject (dst=1,1)
        @(negedge CLK); L_VALID = 0; W_RX_VALID = 1; W_RX = {6'd0, 2'd1, 2'd1, 24'hAABBCC};
        @(posedge CLK); #1;
        if (L_OUT_VALID && L_OUT_FLIT[23:0] == 24'hAABBCC) pass_cnt = pass_cnt + 1; else fail_cnt = fail_cnt + 1;

        // 3. Route North -> South Bypass (dst=1,0)
        @(negedge CLK); W_RX_VALID = 0; N_RX_VALID = 1; N_RX = {6'd0, 2'd1, 2'd0, 24'hCAFE01};
        @(posedge CLK); #1;
        if (S_TX_VALID && S_TX[23:0] == 24'hCAFE01) pass_cnt = pass_cnt + 1; else fail_cnt = fail_cnt + 1;

        // 4. Local -> West (dst=0,1)
        @(negedge CLK); N_RX_VALID = 0; L_VALID = 1; L_FLIT = {6'd0, 2'd0, 2'd1, 24'h00FF55};
        @(posedge CLK); #1;
        if (W_TX_VALID && W_TX[23:0] == 24'h00FF55) pass_cnt = pass_cnt + 1; else fail_cnt = fail_cnt + 1;

        $display("[SUMMARY] layout-noc-router: %0d passed, %0d failed", pass_cnt, fail_cnt);
        if (fail_cnt != 0) $fatal(1, "NoC router test failed");
        $finish;
    end
endmodule
