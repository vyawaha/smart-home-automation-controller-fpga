module ctrl_fsm
(
    input logic clk,
    input logic rst_n,

    input logic motion,
    input logic dark,
    input logic temp_high,
    input logic door_open,

    input logic security_mode,
    input logic manual_override,

    input logic scheduler_event,

    output logic [7:0] light_level,
    output logic [7:0] fan_speed,

    output logic ac_control,
    output logic alarm,

    output logic [2:0] state_debug
);

typedef enum logic [2:0]
{
    IDLE        = 3'b000,
    SCHEDULE    = 3'b001,
    SENSOR_AUTO = 3'b010,
    MANUAL      = 3'b011,
    ALARM_STATE = 3'b100
} state_t;

state_t state;
state_t next_state;

always_ff @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        state <= IDLE;
    else
        state <= next_state;
end

always_comb
begin

    next_state = state;

    if(security_mode && door_open)
        next_state = ALARM_STATE;

    else if(manual_override)
        next_state = MANUAL;

    else if(motion && dark)
        next_state = SENSOR_AUTO;

    else if(scheduler_event)
        next_state = SCHEDULE;

    else
        next_state = IDLE;
end

always_comb
begin

    light_level = 0;
    fan_speed   = 0;

    ac_control  = 0;
    alarm       = 0;

    case(state)

        IDLE:
        begin
        end

        SCHEDULE:
        begin
            light_level = 8'd120;
        end

        SENSOR_AUTO:
        begin
            light_level = 8'd220;

            if(temp_high)
                fan_speed = 8'd180;
        end

        MANUAL:
        begin
            light_level = 8'd255;
            fan_speed   = 8'd255;
        end

        ALARM_STATE:
        begin
            alarm = 1'b1;
        end

    endcase

end

assign state_debug = state;

endmodule