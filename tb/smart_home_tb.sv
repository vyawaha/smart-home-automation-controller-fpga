`timescale 1ns/1ps

module smart_home_tb;

logic clk;
logic rst_n;

logic pir;
logic dark;
logic temp_high;
logic door_open;
logic security_mode;

logic uart_rx_pin;

wire light_pwm;
wire fan_pwm;
wire ac_control;
wire alarm;

smart_home_top DUT
(
    .clk(clk),
    .rst_n(rst_n),

    .pir(pir),
    .dark(dark),
    .temp_high(temp_high),
    .door_open(door_open),

    .security_mode(security_mode),

    .uart_rx_pin(uart_rx_pin),

    .light_pwm(light_pwm),
    .fan_pwm(fan_pwm),

    .ac_control(ac_control),
    .alarm(alarm)
);

always #10 clk = ~clk;

initial
begin

    clk = 0;

    rst_n = 0;

    pir = 0;
    dark = 0;
    temp_high = 0;
    door_open = 0;
    security_mode = 0;

    uart_rx_pin = 1'b1;

    $dumpfile("simulation/vcd/smart_home.vcd");
    $dumpvars(0, smart_home_tb);

    #100;

    rst_n = 1;

    //-------------------------------------------------
    // TEST 1
    //-------------------------------------------------

    $display("TEST1 RESET COMPLETE");

    #1000;

    //-------------------------------------------------
    // TEST 2
    //-------------------------------------------------

    $display("TEST2 MOTION + DARK");

    dark = 1;
    pir  = 1;

    #5000;

    pir = 0;

    #5000;

    //-------------------------------------------------
    // TEST 3
    //-------------------------------------------------

    $display("TEST3 TEMP HIGH");

    temp_high = 1;

    #5000;

    temp_high = 0;

    #5000;

    //-------------------------------------------------
    // TEST 4
    //-------------------------------------------------

    $display("TEST4 SECURITY ALARM");

    security_mode = 1;
    door_open     = 1;

    #5000;

    security_mode = 0;
    door_open     = 0;

    #5000;

    //-------------------------------------------------
    // TEST 5
    //-------------------------------------------------

    $display("TEST5 UART OVERRIDE");

    force DUT.manual_override = 1;

    #5000;

    release DUT.manual_override;

    #5000;

    //-------------------------------------------------
    // TEST 6
    //-------------------------------------------------

    $display("TEST6 COMBINED SENSOR TEST");

    pir = 1;
    dark = 1;
    temp_high = 1;

    #10000;

    pir = 0;
    dark = 0;
    temp_high = 0;

    #10000;

    $display("ALL TESTS COMPLETED");

    $finish;

end

endmodule