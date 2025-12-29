import QtQuick
import QtQuick3D

Node {
    id: node

    property real front_left_duration : 0
    property real front_right_duration : 0
    property real rear_left_duration : 0
    property real rear_right_duration : 0
    FrameAnimation{
        running: true
        onTriggered: {
            front_left.eulerRotation.y += front_left_duration == 0? 0: (360 / (front_left_duration / 1000)) * frameTime
            front_right.eulerRotation.y += front_right_duration ==0? 0: (360 / (front_right_duration / 1000)) * frameTime
            rear_left.eulerRotation.y += rear_left_duration ==0 ? 0: (360 / (rear_left_duration / 1000)) * frameTime
            rear_right.eulerRotation.y += rear_right_duration==0? 0:(360 / (rear_right_duration / 1000)) * frameTime
        }
    }

    function calculateRPM(rpm)
    {
        return 1000.0 / (rpm/60)
    }

    function setRPM(front_left, front_right, rear_left, rear_right){
        front_left_duration= calculateRPM(front_left)
        front_right_duration= calculateRPM(front_right)
        rear_left_duration= calculateRPM(rear_left)
        rear_right_duration= calculateRPM(rear_right)

    }

    // Resources
    PrincipledMaterial {
        id: material_005_material
        objectName: "Material.005"
        baseColor: "#ff000000"
        roughness: 0.5
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: material_013_material
        objectName: "Material.013"
        baseColor: "#ffe70000"
        metalness: 1
        roughness: 0.20454546809196472
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: material_004_material
        objectName: "Material.004"
        baseColor: "#ff000000"
        roughness: 0.5
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: material_014_material
        objectName: "Material.014"
        baseColor: "#ffe70000"
        metalness: 1
        roughness: 0.2136363685131073
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: material_009_material
        objectName: "Material.009"
        baseColor: "#ffe70000"
        metalness: 1
        roughness: 0.19999998807907104
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: material_011_material
        objectName: "Material.011"
        baseColor: "#ffe70000"
        metalness: 1
        roughness: 0.19999998807907104
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: material_010_material
        objectName: "Material.010"
        baseColor: "#ffe70000"
        metalness: 1
        roughness: 0.20454546809196472
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: material_007_material
        objectName: "Material.007"
        baseColor: "#ffe70000"
        metalness: 1
        roughness: 0.209090918302536
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: material_003_material
        objectName: "Material.003"
        baseColor: "#ff000000"
        roughness: 0.5
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: material_008_material
        objectName: "Material.008"
        baseColor: "#ffe70000"
        metalness: 1
        roughness: 0.19999998807907104
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: material_001_material
        objectName: "Material.001"
        baseColor: "#ff3e3f3f"
        roughness: 0.6136363744735718
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: material_015_material
        objectName: "Material.015"
        baseColor: "#50e7e7e7"
        metalness: 1
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    PrincipledMaterial {
        id: material_002_material
        objectName: "Material.002"
        baseColor: "#ffe7e7e7"
        metalness: 1
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: material_019_material
        objectName: "Material.019"
        baseColor: "#ff000000"
        roughness: 0.5
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: material_018_material
        objectName: "Material.018"
        baseColor: "#ff000000"
        roughness: 0.5
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: material_017_material
        objectName: "Material.017"
        baseColor: "#ff000000"
        metalness: 0.13181817531585693
        roughness: 0.4227272868156433
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: material_016_material
        objectName: "Material.016"
        baseColor: "#2de7e7e7"
        metalness: 0.5727272629737854
        roughness: 0.13181817531585693
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Blend
    }
    PrincipledMaterial {
        id: material_012_material
        objectName: "Material.012"
        baseColor: "#ffe70000"
        metalness: 1
        roughness: 0.20454546809196472
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }
    PrincipledMaterial {
        id: material_006_material
        objectName: "Material.006"
        baseColor: "#ff000000"
        roughness: 0.5
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
    }

    // Nodes:
    Model {
        id: body
        objectName: "body"
        source: "meshes/body_mesh.mesh"
        materials: [
            material_001_material
        ]
        Model {
            id: base_lenses
            objectName: "base_lenses"
            source: "meshes/base_lenses_mesh.mesh"
            materials: [
                material_015_material
            ]
        }
        Model {
            id: base_metal_parts
            objectName: "base_metal_parts"
            source: "meshes/base_metal_parts_mesh.mesh"
            materials: [
                material_002_material
            ]
        }
        Model {
            id: camera_yaw
            objectName: "camera_yaw"
            position: Qt.vector3d(0.0415103, 0.00641695, 0.0108013)
            source: "meshes/camera_yaw_mesh.mesh"
            materials: [
                material_019_material
            ]
            Model {
                id: camera_pitch
                objectName: "camera_pitch"
                position: Qt.vector3d(0, -0.02, 0.005)
                source: "meshes/camera_pitch_mesh.mesh"
                materials: [
                    material_018_material
                ]
                Model {
                    id: camera_chassis
                    objectName: "camera_chassis"
                    position: Qt.vector3d(0.00749999, -0.00576606, -0.0161711)
                    source: "meshes/camera_chassis_mesh.mesh"
                    materials: [
                        material_017_material
                    ]
                    Model {
                        id: camera_lens
                        objectName: "camera_lens"
                        position: Qt.vector3d(0.000989728, 0.000149112, 0.000119761)
                        source: "meshes/camera_lens_mesh.mesh"
                        materials: [
                            material_016_material
                        ]
                    }
                }
            }
        }
        Model {
            id: helix_a_joint_front_left
            objectName: "helix_a_joint_front_left"
            position: Qt.vector3d(0.055444, -0.014343, -0.15257)
            rotation: Qt.quaternion(0.707107, 0, 0.707107, 0)
            scale: Qt.vector3d(1, 1, 1)
            source: "meshes/helix_a_joint_mesh.mesh"
            materials: [
                material_012_material
            ]
            Model {
                id: front_left
                objectName: "helix_a"
                source: "meshes/helix_a_mesh.mesh"
                materials: [
                    material_006_material
                ]

            }
            Model {
                id: helix_a_plates
                objectName: "helix_a_plates"
                source: "meshes/helix_a_plates_mesh.mesh"
                materials: [
                    material_011_material
                ]
            }
        }
        Model {
            id: helix_a_joint_front_right
            objectName: "helix_a_joint_front_right"
            position: Qt.vector3d(0.055444, -0.014343, 0.15257)
            source: "meshes/helix_a_joint_001_mesh.mesh"
            materials: [
                material_013_material
            ]
            Model {
                id: front_right
                objectName: "helix_a.001"
                source: "meshes/helix_a_001_mesh.mesh"
                materials: [
                    material_004_material
                ]

            }
            Model {
                id: helix_a_plates_001
                objectName: "helix_a_plates.001"
                source: "meshes/helix_a_plates_001_mesh.mesh"
                materials: [
                    material_014_material
                ]
            }
        }
        Model {
            id: helix_a_joint_rear_left
            objectName: "helix_a_joint_rear_left"
            position: Qt.vector3d(-0.177165, -0.034343, -0.127624)
            source: "meshes/helix_a_joint_002_mesh.mesh"
            materials: [
                material_009_material
            ]
            Model {
                id: rear_left
                objectName: "helix_a.002"
                source: "meshes/helix_a_002_mesh.mesh"
                materials: [
                    material_005_material
                ]


            }
            Model {
                id: helix_a_plates_002
                objectName: "helix_a_plates.002"
                source: "meshes/helix_a_plates_002_mesh.mesh"
                materials: [
                    material_010_material
                ]
            }
        }
        Model {
            id: helix_a_joint_rear_right
            objectName: "helix_a_joint_rear_right"
            position: Qt.vector3d(-0.177165, -0.034343, 0.127624)
            rotation: Qt.quaternion(0.707107, 0, 0.707107, 0)
            scale: Qt.vector3d(1, 1, 1)
            source: "meshes/helix_a_joint_003_mesh.mesh"
            materials: [
                material_007_material
            ]
            Model {
                id: rear_right
                objectName: "helix_a.003"
                source: "meshes/helix_a_003_mesh.mesh"
                materials: [
                    material_003_material
                ]

            }
            Model {
                id: helix_a_plates_003
                objectName: "helix_a_plates.003"
                source: "meshes/helix_a_plates_003_mesh.mesh"
                materials: [
                    material_008_material
                ]
            }
        }
    }



    // Animations:
}
