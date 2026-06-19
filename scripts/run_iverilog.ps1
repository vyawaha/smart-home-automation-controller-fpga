iverilog -g2012 `
-o smart_home_sim `
rtl/clk_en.v `
rtl/debounce.v `
rtl/pwm8.v `
rtl/scenes.v `
rtl/scheduler.v `
rtl/ctrl_fsm.sv `
rtl/uart_rx.sv `
rtl/uart_tx.sv `
rtl/proto_parser.sv `
rtl/smart_home_top.sv `
tb/assertions.sv `
tb/scoreboard.sv `
tb/coverage.sv `
tb/smart_home_tb.sv

vvp smart_home_sim

gtkwave simulation/vcd/smart_home.vcd