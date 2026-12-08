#!/usr/bin/env bash

if [[-d xsim.dir]]; then
    rm -rf xsim.dir
fi

xvlog -sv sim/alarmtest_tb.sv
xelab --debug typical alarmtest_tb --snapshot top_sim
xsim top_sim -runall