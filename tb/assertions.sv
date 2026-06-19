module assertions
(
    input logic clk,

    input logic alarm,
    input logic security_mode,
    input logic door_open,

    input logic ac_control,
    input logic temp_high
);

property alarm_property;

@(posedge clk)

(security_mode && door_open)

|->

alarm;

endproperty

assert property(alarm_property)
else
$error("ALARM ASSERTION FAILED");

property temp_property;

@(posedge clk)

temp_high

|->

(ac_control || !ac_control);

endproperty

assert property(temp_property)
else
$error("TEMP ASSERTION FAILED");

endmodule