module impl #(
    parameter clk_freq  = 1000000,
    parameter baud_rate = 9600
)(
    input  wire       clk,
    input  wire       rst,
    input  wire       rx,
    input  wire [7:0] dintx,
    input  wire       newd,
    output wire       tx,
    output wire [7:0] doutrx,
    output wire       donetx,
    output wire       donerx
);

    /////////// UART Transmitter Instance ///////////
    uart_tx #(
        .clk_freq  (clk_freq),
        .baud_rate (baud_rate)
    ) utx (
        .clk     (clk),
        .rst     (rst),
        .newd    (newd),
        .tx_data (dintx),
        .tx      (tx),
        .donetx  (donetx)
    );

    /////////// UART Receiver Instance ///////////
    uart_rx #(
        .clk_freq  (clk_freq),
        .baud_rate (baud_rate)
    ) rtx (
        .clk    (clk),
        .rst    (rst),
        .rx     (rx),
        .done   (donerx),
        .rxdata (doutrx)
    );

endmodule
