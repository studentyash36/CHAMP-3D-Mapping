#!/bin/bash
source /opt/ros/humble/setup.bash

if [ -f "$HOME/Desktop/CHAMP_3D_MAPPING/config/rviz/fastlio_3d_mapping.rviz" ]; then
    rviz2 -d "$HOME/Desktop/CHAMP_3D_MAPPING/config/rviz/fastlio_3d_mapping.rviz"
else
    rviz2
fi
