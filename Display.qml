import QtQuick
import QtQuick.Layouts
import QtQuick3D
import QtQuick.Effects
import QtCharts
import Qt5Compat.GraphicalEffects

Rectangle {
    id: root
    width: 1920
    height: 1080
    color: "#282A36"

    ColumnLayout{
        anchors.fill: parent
        spacing: 15
        RowLayout{
            spacing: 15
            Item{
                Layout.fillHeight: true
                Layout.fillWidth: true
                Layout.preferredWidth: 120
                Layout.preferredHeight:50
                Container{
                    Image{
                        id: video_stream
                        anchors.fill: parent
                        source: "image://drone_camera/stream"
                        cache: false

                        fillMode: Image.PreserveAspectCrop

                        layer.enabled: true
                        layer.effect: OpacityMask {
                            id: opacityMaskInstance
                            maskSource: Rectangle {
                                id: maskedRect
                                width: video_stream.width
                                height: video_stream.height
                                radius: 15
                            }
                        }


                        Connections{
                            target: drone
                            function onImageReceived(){
                                video_stream.source = "image://drone_camera/stream?id=" + Math.random()
                            }
                        }

                    }
                }
            }

            Item{
                Layout.fillHeight: true
                // Layout.fillWidth: true
                Layout.preferredWidth: root.width * 0.25
                Layout.preferredHeight: 50
                ColumnLayout{
                    anchors.fill: parent
                    Item{
                        Layout.fillWidth: true
                        Layout.preferredWidth: root.width * 0.25
                        Layout.preferredHeight: width/2
                        GridLayout{
                            anchors.fill: parent
                            columns: 2
                            rowSpacing: 1
                            columnSpacing: 1
                            Item{
                                Layout.fillHeight: true
                                Layout.fillWidth: true
                                Layout.preferredWidth: 20
                                Layout.preferredHeight: 20
                                Container{
                                    Text{
                                        id: front_left_speed_txt
                                        text: drone.frontLeftSpeed.toFixed(2)
                                        anchors.centerIn: parent
                                        font.pixelSize: 25
                                        color: "white"
                                    }
                                }
                            }
                            Item{
                                Layout.fillHeight: true
                                Layout.fillWidth: true
                                Layout.preferredWidth: 20
                                Layout.preferredHeight: 20
                                Container{
                                    Text{
                                        id: front_right_speed_txt
                                        text: drone.frontRightSpeed.toFixed(2)
                                        anchors.centerIn: parent
                                        font.pixelSize: 25
                                        color: "white"
                                    }
                                }
                            }
                            Item{
                                Layout.fillHeight: true
                                Layout.fillWidth: true
                                Layout.preferredWidth: 20
                                Layout.preferredHeight: 20
                                Container{
                                    Text{
                                        id: rear_left_speed_txt
                                        text: drone.rearLeftSpeed.toFixed(2)
                                        anchors.centerIn: parent
                                        font.pixelSize: 25
                                        color: "white"
                                    }
                                }
                            }
                            Item{
                                Layout.fillHeight: true
                                Layout.fillWidth: true
                                Layout.preferredWidth: 20
                                Layout.preferredHeight: 20
                                Container{
                                    Text{
                                        id: rear_right_speed_txt
                                        text: drone.rearRightSpeed.toFixed(2)
                                        anchors.centerIn: parent
                                        font.pixelSize: 25
                                        color: "white"
                                    }
                                }
                            }
                        }
                    }
                    Item{
                        Layout.fillHeight: true
                        Layout.fillWidth: true
                        Layout.preferredWidth: root.width * 0.25
                        Layout.preferredHeight: 50
                        Container{
                            DroneView{
                                id: drone_view
                            }
                        }
                    }
                }
            }


        }
        Item{
            // Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.preferredWidth: 72
            Layout.preferredHeight: root.height * 0.4
            Container{
                RowLayout{
                    anchors.fill: parent
                    anchors.margins: 12
                    Item{
                        Layout.fillHeight: true
                        Layout.fillWidth: true
                        Layout.preferredWidth: 72
                        Layout.preferredHeight: 50
                        Layout.alignment: Qt.AlignCenter
                        GridLayout
                        {
                            anchors.fill: parent
                            columns: 3
                            Card{
                                cardName: "roll"
                                cardValue: drone.roll
                            }
                            Card{
                                cardName: "pitch"
                                cardValue: drone.pitch
                            }
                            Card{
                                cardName: "yaw"
                                cardValue: drone.yaw
                            }
                            Card{
                                cardName: "rollVel"
                                cardValue: drone.rollVelocity
                            }
                            Card{
                                cardName: "pitchVel"
                                cardValue: drone.pitchVelocity
                            }
                            Card{
                                cardName: "yawVel"
                                cardValue: drone.yawVelocity
                            }
                            Card{
                                cardName: "altitude"
                                cardValue: drone.altitude
                            }
                            Card{
                                cardName: "battery"
                                cardValue: drone.batteryPercent
                            }
                        }
                    }
                    Item{
                        Layout.fillHeight: true
                        Layout.fillWidth: true
                        Layout.preferredWidth: 72
                        Layout.preferredHeight: 50
                        Container{
                            color: "#282A36"
                            border.width: 2
                            border.color: Qt.rgba(0,1,0,1)
                            ChartView {
                                id: chartView
                                anchors.fill: parent
                                antialiasing: true

                                property double startTime: Date.now() / 1000

                                ValueAxis {
                                    id: axisX
                                    min: 0
                                    max: 5
                                }

                                ValueAxis {
                                    id: axisY
                                    titleText: "Altitude (m)"
                                    min: 0
                                    max: 10
                                }

                                LineSeries {
                                    id: altSeries
                                    name: "Altitude"
                                    axisX: axisX
                                    axisY: axisY
                                    useOpenGL: true
                                }



                                LineSeries {
                                    id: targetAltSeries
                                    name: "Target Altitude"
                                    color: "#ffaa00" // Orange/Gold
                                    axisX: axisX
                                    axisY: axisY
                                    useOpenGL: true
                                }

                                Connections{
                                    target: drone
                                    function onDataChanged()
                                    {
                                        let now = (Date.now() / 1000) - chartView.startTime;

                                        altSeries.append(now, drone.altitude);
                                        targetAltSeries.append(now, drone.targetAltitude)

                                        if (now > 5) {
                                            axisX.min = now - 5;
                                            axisX.max = now;
                                        }

                                        let maxValue = Math.max(drone.altitude, drone.targetAltitude);
                                        if (maxValue > axisY.max - 0.5) {
                                            axisY.max = maxValue + 1;
                                        }

                                        while (altSeries.count > 0 && altSeries.at(0).x < (now - 6)) {
                                            altSeries.remove(0)
                                            targetAltSeries.remove(0)
                                        }

                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }



    component Container : Rectangle{
        id: container
        radius: 15
        color: "#808080"
        anchors.fill: parent
        anchors.margins: 6
    }

    component Card : Rectangle{
        id: card
        Layout.preferredHeight: 30
        Layout.preferredWidth: 90
        Layout.fillHeight: true
        Layout.fillWidth: true
        radius: 15
        color: "#282A36"
        property string cardName: "test"
        property double cardValue: 0.0

        Rectangle{
            id: line
            height: card.height * 0.8
            width: card.width * 0.04
            radius: height/2
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left
            anchors.leftMargin: 10
            color: Qt.rgba(0,1,0,1)
        }

        Text{
            text: card.cardName
            anchors.left: line.right
            anchors.leftMargin: 12
            anchors.top: card.top
            anchors.topMargin: 12
            color: "white"
            font.pixelSize: card.height < 90? 15: 25
        }
        Text{
            text: card.cardValue.toFixed(2)
            anchors.right: card.right
            anchors.rightMargin: 10
            anchors.bottom: card.bottom
            anchors.bottomMargin: 12
            color: "white"
            font.pixelSize: card.height<90? 25: 55
        }
    }

}
