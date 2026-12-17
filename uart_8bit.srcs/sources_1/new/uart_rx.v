module uart_rx #(
    parameter clk_freq  = 1000000, // 1 MHz
    parameter baud_rate = 9600
)(
    input  wire       clk,
    input  wire       rst,
    input  wire       rx,
    output reg        done,
    output reg  [7:0] rxdata
);

    localparam clkcount = (clk_freq / baud_rate);

    integer count  = 0;
    integer counts = 0;
    reg     uclk   = 0;

    localparam [1:0] idle  = 2'b00,
                     start = 2'b01,
                     stop  = 2'b10;

    reg [1:0] state = idle;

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

    /////////// UART Receiver FSM ///////////
    always @(posedge uclk or posedge rst) begin
        if (rst) begin
            state  <= idle;
            rxdata <= 8'h00;
            counts <= 0;
            done   <= 1'b0;
        end else begin
            case (state)
                idle: begin
                    rxdata <= 8'h00;
                    counts <= 0;
                    done   <= 1'b0;
                    if (rx == 1'b0) // Detect start bit
                        state <= start;
                    else
                        state <= idle;
                end

                start: begin
                    if (counts < 8) begin
                        counts <= counts + 1;
                        rxdata <= {rx, rxdata[7:1]}; // LSB first
                    end else begin
                        counts <= 0;
                        state  <= stop;
                    end
                end

                stop: begin
                    if (rx == 1'b1) begin // Verify stop bit
                        done <= 1'b1;
                    end
                    state <= idle;
                end

                default: state <= idle;
            endcase
        end
    end

endmodule
