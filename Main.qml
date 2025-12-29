import QtQuick
import QtQuick.Layouts

Window {
    minimumWidth: 1080
    minimumHeight: 720
    width: Window.width
    height: Window.height
    visible: true
    title: qsTr("Drone")

    Display{
        anchors.fill: parent
        focus: true
        Keys.onPressed: event =>{
                            if(event.text === "w"){
                                                                                drone.moveForward();
                                                    }
                            if(event.text === "a"){
                                                                                drone.turnLeft();
                                                    }
                            if(event.text === "s"){
                                                                                drone.moveBackward();
                                                    }
                            if(event.text === "d"){
                                                                                drone.turnRight();
                                                    }
                            if(event.text === "W"){
                                                                                drone.increaseTargetAltitude();
                                                    }
                            if(event.text === "A"){
                                                                                drone.strafeLeft();
                                                    }
                            if(event.text === "S"){
                                                                                drone.decreaseTargetAltitude();
                                                    }
                            if(event.text === "D"){
                                                                                drone.strafeRight();
                                                    }

                                                    drone.publish_cmd()
                        }
    }


}
