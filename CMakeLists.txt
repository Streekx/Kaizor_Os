cmake_minimum_required(VERSION 3.16)

project(KaizorShell)

set(CMAKE_CXX_STANDARD 17)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup()

qt_add_executable(KaizorShell
    desktop/shell/main.cpp
)

qt_add_qml_module(KaizorShell
    URI KaizorShell
    VERSION 1.0
    QML_FILES
        desktop/shell/Main.qml
        desktop/shell/Taskbar.qml
)

target_link_libraries(KaizorShell
    PRIVATE Qt6::Quick
)
