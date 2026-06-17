#!/usr/bin/env bash

mkdir -p waveforms

iverilog -g2012 -o traffic_light_sim \
rtl/traffic_light_controller.sv \
tb/tb_traffic_light_controller.sv

vvp traffic_light_sim

gtkwave waveforms/traffic_light.vcd