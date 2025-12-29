
qt6_add_qml_module(Drone3D
  URI Drone3D
    VERSION 1.0
    QML_FILES Drone3D.qml
    RESOURCES
    meshes/base_lenses_mesh.mesh
    meshes/base_metal_parts_mesh.mesh
    meshes/body_mesh.mesh
    meshes/camera_chassis_mesh.mesh
    meshes/camera_lens_mesh.mesh
    meshes/camera_pitch_mesh.mesh
    meshes/camera_yaw_mesh.mesh
    meshes/helix_a_001_mesh.mesh
    meshes/helix_a_002_mesh.mesh
    meshes/helix_a_003_mesh.mesh
    meshes/helix_a_joint_001_mesh.mesh
    meshes/helix_a_joint_002_mesh.mesh
    meshes/helix_a_joint_003_mesh.mesh
    meshes/helix_a_joint_mesh.mesh
    meshes/helix_a_mesh.mesh
    meshes/helix_a_plates_001_mesh.mesh
    meshes/helix_a_plates_002_mesh.mesh
    meshes/helix_a_plates_003_mesh.mesh
    meshes/helix_a_plates_mesh.mesh

)
target_link_libraries(appDrone PRIVATE
    Drone3D
)
