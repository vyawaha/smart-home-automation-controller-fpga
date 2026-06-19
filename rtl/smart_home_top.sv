module smart_home_top
(
    input wire clk,
    input wire rst_n,

    input wire pir,
    input wire dark,
    input wire temp_high,
    input wire door_open,

    input wire security_mode,
    input wire uart_rx_pin,

    output wire light_pwm,
    output wire fan_pwm,

    output wire ac_control,
    output wire alarm
);

wire tick_1k;
wire tick_10;

clk_en #(.TICK_HZ(1000))
u_tick1k
(
    .clk(clk),
    .rst_n(rst_n),
    .tick(tick_1k)
);

clk_en #(.TICK_HZ(10))
u_tick10
(
    .clk(clk),
    .rst_n(rst_n),
    .tick(tick_10)
);

wire [7:0] rx_data;
wire rx_done;

uart_rx u_uart_rx
(
    .clk(clk),
    .rst_n(rst_n),
    .rx(uart_rx_pin),
    .rx_data(rx_data),
    .rx_done(rx_done)
);

wire manual_override;

proto_parser u_proto
(
    .clk(clk),
    .rst_n(rst_n),
    .rx_data(rx_data),
    .rx_done(rx_done),
    .manual_override(manual_override)
);

wire [7:0] light_level;
wire [7:0] fan_speed;

wire [2:0] state_debug;

ctrl_fsm u_ctrl
(
    .clk(clk),
    .rst_n(rst_n),

    .motion(pir),
    .dark(dark),
    .temp_high(temp_high),
    .door_open(door_open),

    .security_mode(security_mode),
    .manual_override(manual_override),

    .scheduler_event(1'b0),

    .light_level(light_level),
    .fan_speed(fan_speed),

    .ac_control(ac_control),
    .alarm(alarm),

    .state_debug(state_debug)
);

pwm8 light_pwm_gen
(
    .clk(clk),
    .rst_n(rst_n),
    .tick_1k(tick_1k),
    .duty(light_level),
    .pwm_out(light_pwm)
);

pwm8 fan_pwm_gen
(
    .clk(clk),
    .rst_n(rst_n),
    .tick_1k(tick_1k),
    .duty(fan_speed),
    .pwm_out(fan_pwm)
);

endmodule