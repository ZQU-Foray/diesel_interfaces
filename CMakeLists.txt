cmake_minimum_required(VERSION 3.8)
project(diesel_interfaces)
find_package(ament_cmake REQUIRED)
find_package(rosidl_default_generators REQUIRED)
find_package(builtin_interfaces REQUIRED)
rosidl_generate_interfaces(${PROJECT_NAME}
  "generated/msg/Observation.msg"
  "generated/msg/ObservationArray.msg"
  "generated/msg/TrackedTarget.msg"
  "generated/msg/WorldSnapshot.msg"
  "generated/msg/GimbalCommand.msg"
  DEPENDENCIES builtin_interfaces
)
ament_package()