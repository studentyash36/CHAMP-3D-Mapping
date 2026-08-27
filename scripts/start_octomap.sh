#!/bin/bash
source /opt/ros/humble/setup.bash

ros2 run octomap_server octomap_server_node \
    --ros-args \
    -p use_sim_time:=true \
    -r cloud_in:=/cloud_registered \
    -p frame_id:=camera_init \
    -p base_frame_id:=body \
    -p resolution:=0.10 \
    -p sensor_model.max_range:=8.0 \
    -p pointcloud_min_z:=-0.5 \
    -p pointcloud_max_z:=2.5 \
    -p occupancy_min_z:=-0.5 \
    -p occupancy_max_z:=2.5 \
    -p filter_speckles:=true
