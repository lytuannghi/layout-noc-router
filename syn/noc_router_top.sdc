create_clock -name clk -period 5.000 [get_ports CLK]
set_input_delay 1.0 -clock clk [all_inputs]
set_output_delay 1.0 -clock clk [all_outputs]
