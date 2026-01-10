cmake_minimum_required(VERSION 3.16)

project(Drone VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Charts Widgets)
find_package(zenohc REQUIRED)
find_package(zenohcxx REQUIRED)
find_package(icecream-cpp)
qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(appDrone
    main.cpp
)

qt_add_qml_module(appDrone
    URI Drone
    VERSION 1.0
    QML_FILES
        Main.qml
        SOURCES dronebridge.h dronebridge.cpp
        SOURCES imageprovider.h imageprovider.cpp
        SOURCES CSVWriter.h
        QML_FILES Display.qml
        QML_FILES DroneView.qml
)


add_subdirectory(Drone3D)


# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appDrone PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appDrone
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appDrone
    PRIVATE
    Qt6::Quick
    Qt6::Charts
    Qt6::Widgets
    zenohcxx::zenohc
    icecream-cpp::icecream-cpp
)



include(GNUInstallDirs)


install(TARGETS appDrone
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
