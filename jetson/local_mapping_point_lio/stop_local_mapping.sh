#!/usr/bin/env bash
pkill -f pointlio_mapping 2>/dev/null || true
pkill -f livox_ros_driver2_node 2>/dev/null || true
pkill -f "local_mapping_mid360.launch.py" 2>/dev/null || true
pkill -f rviz2 2>/dev/null || true
