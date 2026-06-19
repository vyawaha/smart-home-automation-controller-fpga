module scoreboard
(
    input logic clk,

    input logic alarm,
    input logic light_pwm,
    input logic fan_pwm
);

integer alarm_count;
integer light_count;
integer fan_count;

always @(posedge clk)
begin

    if(alarm)
        alarm_count++;

    if(light_pwm)
        light_count++;

    if(fan_pwm)
        fan_count++;

end

final
begin

    $display("--------------------------------");
    $display("SCOREBOARD REPORT");
    $display("--------------------------------");

    $display("ALARM ACTIVE CYCLES : %0d",
             alarm_count);

    $display("LIGHT ACTIVE CYCLES : %0d",
             light_count);

    $display("FAN ACTIVE CYCLES   : %0d",
             fan_count);

    $display("--------------------------------");

end

endmodule