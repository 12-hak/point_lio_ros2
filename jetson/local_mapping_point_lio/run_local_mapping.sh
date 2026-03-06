#!/usr/bin/env bash
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROS_DISTRO="${ROS_DISTRO:-foxy}"
WS_LIVOX="${WS_LIVOX_INSTALL:-$HOME/ws_livox/install}"
WS_G1="${WS_G1_INSTALL:-$HOME/development/state_e/g1_slam_nav/install}"
export ROS_DOMAIN_ID="${ROS_DOMAIN_ID:-42}"
export ROS_LOCALHOST_ONLY="${ROS_LOCALHOST_ONLY:-1}"
export RMW_IMPLEMENTATION="${RMW_IMPLEMENTATION:-rmw_cyclonedds_cpp}"
if [ -z "${CYCLONEDDS_URI}" ] && [ -f "$SCRIPT_DIR/config/cyclonedds_jetson.xml" ]; then
  export CYCLONEDDS_URI="file://$SCRIPT_DIR/config/cyclonedds_jetson.xml"
fi
source /opt/ros/$ROS_DISTRO/setup.bash
[ -f "$WS_LIVOX/setup.bash" ] && source "$WS_LIVOX/setup.bash"
[ -f "$WS_G1/setup.bash" ] && source "$WS_G1/setup.bash"
exec ros2 launch "$SCRIPT_DIR/launch/local_mapping_mid360.launch.py" "$@"
