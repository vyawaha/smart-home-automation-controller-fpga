module uart_tx
#
(
    parameter CLKS_PER_BIT = 434
)
(
    input wire clk,
    input wire rst_n,

    input wire tx_start,
    input wire [7:0] tx_data,

    output reg tx,
    output reg tx_done
);

reg [15:0] clk_count;
reg [2:0] bit_index;

reg [2:0] state;

localparam IDLE  = 0;
localparam START = 1;
localparam DATA  = 2;
localparam STOP  = 3;

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        tx <= 1'b1;
        state <= IDLE;
    end
    else
    begin

        tx_done <= 0;

        case(state)

            IDLE:
            begin
                tx <= 1'b1;

                if(tx_start)
                begin
                    state <= START;
                    clk_count <= 0;
                end
            end

            START:
            begin
                tx <= 0;

                if(clk_count == CLKS_PER_BIT-1)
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
                tx <= tx_data[bit_index];

                if(clk_count == CLKS_PER_BIT-1)
                begin
                    clk_count <= 0;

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
                tx <= 1'b1;

                if(clk_count == CLKS_PER_BIT-1)
                begin
                    tx_done <= 1;
                    state <= IDLE;
                end
                else
                    clk_count <= clk_count + 1;
            end

        endcase
    end
end

endmodule