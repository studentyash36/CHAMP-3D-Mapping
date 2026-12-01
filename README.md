# CHAMP 3D Mapping

3D LiDAR mapping simulation using:

- ROS 2 Humble
- CHAMP
- Gazebo
- FAST-LIO2
- OctoMap
- RViz2

## System Architecture

CHAMP + Gazebo
        ↓
Simulated 3D LiDAR + IMU
        ↓
FAST-LIO2
        ↓
/cloud_registered
/Laser_map
/path
        ↓
OctoMap
        ↓
3D occupancy representation
        ↓
RViz2

## Main Objective

Generate a detailed 3D map of a simulated environment using
LiDAR + IMU based localization and mapping.

## Main ROS Topics

Input:
- /lidar/points
- /imu/data

FAST-LIO2:
- /cloud_registered
- /cloud_registered_body
- /Laser_map
- /path
- /Odometry

OctoMap:
- /octomap_binary
- /octomap_full
- /octomap_point_cloud_centers
- /occupied_cells_vis_array

## Coordinate Frames

- camera_init
- body
- lidar_3d_link

## Important Configuration Files

CHAMP LiDAR:
config/champ/accessories.urdf.xacro

FAST-LIO2:
config/fastlio/champ_sim.yaml

RViz:
config/rviz/fastlio_3d_mapping.rviz

## Existing ROS Workspaces

The original ROS workspaces remain outside this repository:

~/champ
~/fastlio_ws

They are intentionally not committed to Git.

## Start Simulation

### Terminal 1 — CHAMP + Gazebo

source /opt/ros/humble/setup.bash

source ~/champ/install/setup.bash

ros2 launch champ_config gazebo.launch.py

### Terminal 2 — FAST-LIO2

source /opt/ros/humble/setup.bash

source ~/fastlio_ws/src/install/setup.bash

FASTLIO_INSTALL=~/fastlio_ws/src/install/fast_lio/share/fast_lio

ros2 launch fast_lio mapping_champ.launch.py \
  config_path:="$FASTLIO_INSTALL/config" \
  config_file:=champ_sim.yaml \
  use_sim_time:=true \
  rviz:=false

### Terminal 3 — OctoMap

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

### Terminal 4 — RViz2

source /opt/ros/humble/setup.bash


rviz2 -d ~/Desktop/CHAMP_3D_MAPPING/config/rviz/fastlio_3d_mapping.rviz

## Robot Motion

Slow forward motion:

ros2 topic pub -r 10 /cmd_vel \
geometry_msgs/msg/Twist \
"{linear: {x: 0.04, y: 0.0, z: 0.0}, angular: {x: 0.0, y: 0.0, z: 0.0}}"

Stop:

ros2 topic pub --once /cmd_vel \
geometry_msgs/msg/Twist \
"{linear: {x: 0.0, y: 0.0, z: 0.0}, angular: {x: 0.0, y: 0.0, z: 0.0}}"

## Notes

The simulated LiDAR is configured as a 3D Gazebo ray sensor.
It is not an exact simulation of a specific commercial LiDAR.

The repository stores project configuration and scripts rather
than the full ROS workspaces and generated build artifacts.
