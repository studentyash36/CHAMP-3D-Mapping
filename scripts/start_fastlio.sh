#!/bin/bash
source /opt/ros/humble/setup.bash
source ~/fastlio_ws/src/install/setup.bash

FASTLIO_INSTALL=~/fastlio_ws/src/install/fast_lio

ros2 launch fast_lio mapping_champ.launch.py \
    config_path:="$FASTLIO_INSTALL/config" \
    config_file:=champ_sim.yaml \
    use_sim_time:=true \
    rviz:=false
