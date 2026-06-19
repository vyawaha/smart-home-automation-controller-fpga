module uart_rx
#
(
    parameter CLKS_PER_BIT = 434
)
(
    input wire clk,
    input wire rst_n,
    input wire rx,

    output reg [7:0] rx_data,
    output reg rx_done
);

reg [15:0] clk_count;
reg [2:0] bit_index;
reg [7:0] rx_shift;

reg [2:0] state;

localparam IDLE   = 0;
localparam START  = 1;
localparam DATA   = 2;
localparam STOP   = 3;

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        state <= IDLE;
        rx_done <= 0;
    end
    else
    begin

        rx_done <= 0;

        case(state)

            IDLE:
            begin
                if(rx == 0)
                begin
                    clk_count <= 0;
                    state <= START;
                end
            end

            START:
            begin
                if(clk_count == (CLKS_PER_BIT/2))
                begin
                    clk_count <= 0;
                    bit_index <= 0;
                    state <= DATA;
                end
                else
                    clk_count <= clk_count + 1;
            end

            DATA:
            begin
                if(clk_count == CLKS_PER_BIT-1)
                begin
                    clk_count <= 0;

                    rx_shift[bit_index] <= rx;

                    if(bit_index == 7)
                        state <= STOP;
                    else
                        bit_index <= bit_index + 1;
                end
                else
                    clk_count <= clk_count + 1;
            end

            STOP:
            begin
                if(clk_count == CLKS_PER_BIT-1)
                begin
                    rx_data <= rx_shift;
                    rx_done <= 1;
                    state <= IDLE;
                end
                else
                    clk_count <= clk_count + 1;
            end

        endcase

    end
end

endmodule