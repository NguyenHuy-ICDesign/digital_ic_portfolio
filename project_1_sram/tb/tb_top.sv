`timescale 1ns/1ps

module tb_top;

    logic clk;
    logic rst_n;
    logic we, re;
    logic [4:0] addr;
    logic [31:0] wdata;
    logic [31:0] rdata;

    // DUT
    sram dut (
        .clk(clk),
        .rst_n(rst_n),
        .we(we),
        .re(re),
        .addr(addr),
        .wdata(wdata),
        .rdata(rdata)
    );

    // Clock 10ns period
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst_n = 0;
        we = 0;
        re = 0;
        addr = 0;
        wdata = 0;

        #20;
        rst_n = 1;

        // Write
        @(posedge clk);
        we = 1;
        addr = 5'd3;
        wdata = 32'hDEADBEEF;

        @(posedge clk);
        we = 0;

        // Read
        @(posedge clk);
        re = 1;
        addr = 5'd3;

        @(posedge clk);
        re = 0;

        #50;
        $finish;
    end

endmodule
