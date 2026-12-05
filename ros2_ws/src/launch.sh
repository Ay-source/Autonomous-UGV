# Script to launch my ros2 projects
ros2 daemon stop 
ros2 daemon start

#cd /mnt/c/Users/MEE_AY/Documents/Projects/Autonomous-UGV/ros2_ws/

build_augv
export $GAZEBO_SIM_RESOURCE_PATH="$PWD/src"
gz sim -r gazebo/worlds/sand_island_seabed/model.sdf

ros2 launch a300_description view_robot_launch.py

ros2 run ros_gz_sim create -topic robot_description -name a300

ros2 launch control controllers.launch.py

ros2 run ros_gz_bridge parameter_bridge /world/default/clock@rosgraph_msgs/msg/Clock[gz.msgs.Clock

