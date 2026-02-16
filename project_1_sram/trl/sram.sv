module sram #(
    parameter DATA_WIDTH = 32,
    parameter ADDR_WIDTH = 5   // 2^5 = 32 words
)(
    input  logic                     clk,
    input  logic                     rst_n,

    input  logic                     we,      // write enable
    input  logic                     re,      // read enable
    input  logic [ADDR_WIDTH-1:0]    addr,
    input  logic [DATA_WIDTH-1:0]    wdata,
    output logic [DATA_WIDTH-1:0]    rdata
);

    // Memory array
    logic [DATA_WIDTH-1:0] mem [0:(1<<ADDR_WIDTH)-1];

    integer i;

    // Synchronous write
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            for (i = 0; i < (1<<ADDR_WIDTH); i = i + 1)
                mem[i] <= '0;
        end
        else if (we) begin
            mem[addr] <= wdata;
        end
    end

    // Synchronous read
    always_ff @(posedge clk) begin
        if (re)
            rdata <= mem[addr];
    end

endmodule
