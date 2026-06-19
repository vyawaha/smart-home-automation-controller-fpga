module clk_en #
(
    parameter CLK_HZ  = 50000000,
    parameter TICK_HZ = 1000
)
(
    input  wire clk,
    input  wire rst_n,
    output reg  tick
);

localparam DIV = CLK_HZ / TICK_HZ;

reg [$clog2(DIV)-1:0] counter;

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        counter <= 0;
        tick    <= 1'b0;
    end
    else
    begin
        tick <= 1'b0;

        if(counter == DIV-1)
        begin
            counter <= 0;
            tick    <= 1'b1;
        end
        else
        begin
            counter <= counter + 1'b1;
        end
    end
end

endmodule