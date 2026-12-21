cmake_minimum_required(VERSION 3.16)
project(diesel_ros_interfaces_onboard)

find_package(ament_cmake REQUIRED)
find_package(rosidl_default_generators REQUIRED)
find_package(std_msgs REQUIRED)
find_package(geometry_msgs REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  "msg/VisionTarget.msg"
  "msg/VisionTargetArray.msg"
  "msg/VisionObservation.msg"
  "msg/VisionObservationArray.msg"
  "msg/AutonomyIntent.msg"
  DEPENDENCIES std_msgs geometry_msgs
)

ament_export_dependencies(rosidl_default_runtime)

if(BUILD_TESTING)
    find_package(ament_cmake_pytest REQUIRED)
    ament_add_pytest_test(${PROJECT_NAME}_layout
        "${CMAKE_CURRENT_SOURCE_DIR}/../tests/test_package_layout.py"
        ENV "DIESEL_PACKAGE_UNDER_TEST=${PROJECT_NAME}")
endif()

ament_package()
