cmake_minimum_required(VERSION 3.16)
project(diesel_ros_interfaces_robolink)

find_package(ament_cmake REQUIRED)

# 骨架阶段：尚无已评审的 msg/srv/action；不生成接口，不声明消息字段。
# 后续按 foray_docs/interface_contract.md 评审通过后，再在此接入 rosidl 生成。

if(BUILD_TESTING)
    find_package(ament_cmake_pytest REQUIRED)
    ament_add_pytest_test(${PROJECT_NAME}_layout
        "${CMAKE_CURRENT_SOURCE_DIR}/../tests/test_package_layout.py"
        ENV "DIESEL_PACKAGE_UNDER_TEST=${PROJECT_NAME}")
endif()

ament_package()
