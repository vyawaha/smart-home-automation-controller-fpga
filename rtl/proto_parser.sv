module proto_parser
(
    input wire clk,
    input wire rst_n,

    input wire [7:0] rx_data,
    input wire rx_done,

    output reg manual_override
);

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        manual_override <= 0;
    end
    else
    begin
        if(rx_done)
        begin
            if(rx_data == 8'hAA)
                manual_override <= 1'b1;

            if(rx_data == 8'h55)
                manual_override <= 1'b0;
        end
    end
end

endmodule