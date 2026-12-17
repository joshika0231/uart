`timescale 1ns/1ps

module uart_tb;

    reg        clk   = 0;
    reg        rst   = 0;
    reg        rx    = 1;
    reg  [7:0] dintx = 8'h00;
    reg        newd  = 0;

    wire       tx;
    wire [7:0] doutrx;
    wire       donetx;
    wire       donerx;

    integer i;
    integer j;

    reg [7:0] rx_data = 8'h00;
    reg [7:0] tx_data = 8'h00;

    /////////// DUT Instantiation ///////////
    impl #(
        .clk_freq  (1000000),
        .baud_rate (9600)
    ) dut (
        .clk    (clk),
        .rst    (rst),
        .rx     (rx),
        .dintx  (dintx),
        .newd   (newd),
        .tx     (tx),
        .doutrx (doutrx),
        .donetx (donetx),
        .donerx (donerx)
    );

    /////////// Fast Simulation Clock ///////////
    always #5 clk = ~clk;

    /////////// Test Stimulus ///////////
    initial begin
        rst = 1;
        repeat (5) @(posedge clk);
        rst = 0;

        /////////// 1. TX Verification ///////////
        for (i = 0; i < 10; i = i + 1) begin
            rst   = 0;
            newd  = 1;
            dintx = $random;

            wait (tx == 1'b0);
            @(posedge dut.utx.uclk);

            for (j = 0; j < 8; j = j + 1) begin
                @(posedge dut.utx.uclk);
                tx_data = {tx, tx_data[7:1]};
            end

            @(posedge donetx);
            newd = 0;
            $display("[TX %0d] Input dintx = %h | Serial Sampled = %h", i, dintx, tx_data);
            @(posedge dut.utx.uclk);
        end

        /////////// 2. RX Verification ///////////
        for (i = 0; i < 10; i = i + 1) begin
            rst  = 0;
            newd = 0;

            // Start Bit
            rx = 1'b0;
            @(posedge dut.rtx.uclk);

            // 8 Data Bits (LSB first)
            for (j = 0; j < 8; j = j + 1) begin
                @(posedge dut.rtx.uclk);
                rx      = $random & 1'b1;
                rx_data = {rx, rx_data[7:1]};
            end

            // Stop Bit (hold high across transition into stop state)
            @(posedge dut.rtx.uclk);
            rx = 1'b1;
            @(posedge dut.rtx.uclk);

            @(posedge donerx);
            $display("[RX %0d] Serial Driven = %h | Output doutrx = %h", i, rx_data, doutrx);
            @(posedge dut.rtx.uclk);
        end

        #200;
        $display("Simulation Completed Successfully!");
        $finish;
    end

endmodule
