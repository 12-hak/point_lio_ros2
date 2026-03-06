#!/usr/bin/env bash
set -e
ROS_DISTRO="${ROS_DISTRO:-foxy}"
source /opt/ros/$ROS_DISTRO/setup.bash
if [ -d "$HOME/ws_livox" ]; then
  cd "$HOME/ws_livox"
  colcon build --symlink-install
fi
if [ -d "$HOME/development/state_e/g1_slam_nav" ]; then
  cd "$HOME/development/state_e/g1_slam_nav"
  colcon build --symlink-install
fi
