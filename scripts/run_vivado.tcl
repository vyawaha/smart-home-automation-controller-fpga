create_project smart_home_fpga . -part xc7a35tcpg236-1

add_files rtl/clk_en.v
add_files rtl/debounce.v
add_files rtl/pwm8.v
add_files rtl/scenes.v
add_files rtl/scheduler.v
add_files rtl/ctrl_fsm.sv
add_files rtl/uart_rx.sv
add_files rtl/uart_tx.sv
add_files rtl/proto_parser.sv
add_files rtl/smart_home_top.sv

add_files -fileset constrs_1 constraints/smart_home.xdc

set_property top smart_home_top [current_fileset]

launch_runs synth_1

wait_on_run synth_1

launch_runs impl_1

wait_on_run impl_1

launch_runs impl_1 -to_step write_bitstream

wait_on_run impl_1