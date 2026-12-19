read_verilog alu.v
synth_design -top alu -part xc7s50csga324-1 -mode out_of_context
report_utilization -file utilization.rpt
