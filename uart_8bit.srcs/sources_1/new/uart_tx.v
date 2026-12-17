module uart_tx #(
    parameter clk_freq  = 1000000,
    parameter baud_rate = 9600
)(
    input  wire       clk,
    input  wire       rst,
    input  wire       newd,
    input  wire [7:0] tx_data,
    output reg        tx,
    output reg        donetx
);

    localparam clkcount = (clk_freq / baud_rate);

    integer count  = 0;
    integer counts = 0;
    reg     uclk   = 0;

    localparam [1:0] idle     = 2'b00,
                     start    = 2'b01,
                     transfer = 2'b10,
                     done     = 2'b11;

    reg [1:0] state = idle;
    reg [7:0] din   = 8'h00;

    /////////// UART Clock Generator ///////////
    always @(posedge clk) begin
        if (rst) begin
            count <= 0;
            uclk  <= 0;
        end else if (count < (clkcount / 2) - 1) begin
            count <= count + 1;
        end else begin
            count <= 0;
            uclk  <= ~uclk;
        end
    end

    /////////// UART Transmitter FSM ///////////
    always @(posedge uclk or posedge rst) begin
        if (rst) begin
            state  <= idle;
            counts <= 0;
            tx     <= 1'b1;
            donetx <= 1'b0;
            din    <= 8'h00;
        end else begin
            case (state)
                idle: begin
                    counts <= 0;
                    tx     <= 1'b1;
                    donetx <= 1'b0;

                    if (newd) begin
                        state <= transfer;
                        din   <= tx_data;
                        tx    <= 1'b0; // Send start bit
                    end else begin
                        state <= idle;
                    end
                end

                transfer: begin
                    if (counts <= 7) begin
                        counts <= counts + 1;
                        tx     <= din[counts];
                        state  <= transfer;
                    end else begin
                        counts <= 0;
                        tx     <= 1'b1; // Send stop bit
                        state  <= idle;
                        donetx <= 1'b1;
                    end
                end

                default: state <= idle;
            endcase
        end
    end

endmodule
