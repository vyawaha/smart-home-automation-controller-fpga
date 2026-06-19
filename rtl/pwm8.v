module pwm8
(
    input  wire clk,
    input  wire rst_n,
    input  wire tick_1k,
    input  wire [7:0] duty,

    output reg pwm_out
);

reg [7:0] counter;

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        counter <= 0;
        pwm_out <= 0;
    end
    else if(tick_1k)
    begin
        counter <= counter + 1'b1;

        if(counter < duty)
            pwm_out <= 1'b1;
        else
            pwm_out <= 1'b0;
    end
end

endmodule