module coverage
(
    input logic clk,

    input logic pir,
    input logic dark,
    input logic temp_high,
    input logic security_mode,
    input logic door_open
);

covergroup sensor_cg @(posedge clk);

    PIR_COVER:
    coverpoint pir;

    DARK_COVER:
    coverpoint dark;

    TEMP_COVER:
    coverpoint temp_high;

    SECURITY_COVER:
    coverpoint security_mode;

    DOOR_COVER:
    coverpoint door_open;

endgroup

sensor_cg cg = new();

endmodule