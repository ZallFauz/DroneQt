import QtQuick
import QtQuick3D
import QtQuick3D.Helpers
import QtQuick.Effects
import Qt5Compat.GraphicalEffects

import Drone3D

View3D{
    id: drone_view
    visible: true
    anchors.fill: parent
    layer.enabled: true
    layer.effect: OpacityMask {
        id: opacityMaskInstance
        maskSource: Rectangle {
            id: maskedRect
            width: drone_view.width
            height: drone_view.height
            radius: 15
        }
    }



    environment:  SceneEnvironment {
        clearColor: "#282A36"
        backgroundMode: SceneEnvironment.Color
        antialiasingMode: SceneEnvironment.MSAA
    }

    Node{
        eulerRotation.y: -90
        Node{
            id: camera_origin
            eulerRotation.x: drone.altitude <= 0.8 ? (0.8 - drone.altitude) / 0.8 * -50 : 0
            position : drone3D.position
            PerspectiveCamera{
                id: camera_node
                z: 50

                DirectionalLight{

                }

                DirectionalLight{
                    position: Qt.vector3d(0, -10,0)
                    eulerRotation.x: -10
                }
            }
        }
    }

    DirectionalLight{
        position: Qt.vector3d(0, 200,0)
        eulerRotation.x: -90
    }



    Model{
        source: "#Rectangle"
        eulerRotation: Qt.vector3d(-90,0,0)
        position.y: -0.5* 100
        scale: Qt.vector3d(5, 5, 5)
        materials: PrincipledMaterial{
            baseColor: "red"
            opacity: 0.5
        }
    }

    Drone3D{
        id: drone3D
        scale: Qt.vector3d(100, 100, 100)
        position.y : {
            let alt = drone.altitude * 100
            return alt < 900 ? alt: 900
        }
        Component.onCompleted: {
        }
    }

    Connections{
        target: drone
        function onDataChanged(){
            drone3D.setRPM(drone.frontLeftSpeed, drone.frontRightSpeed, drone.rearLeftSpeed, drone.rearRightSpeed)
            drone3D.eulerRotation.x = drone.roll
            drone3D.eulerRotation.z = -drone.pitch
        }
    }



}
