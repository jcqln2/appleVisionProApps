import SwiftUI
import RealityKit

struct ContentView: View {
    var body: some View {
        RealityView { content in
            // Create a simple cube model
            let mesh = MeshResource.generateBox(size: 0.2) // 20cm cube
            let material = SimpleMaterial(color: .blue, isMetallic: false)
            let cubeEntity = ModelEntity(mesh: mesh, materials: [material])
            
            // Position the cube 1 meter in front of the user
            cubeEntity.position = [0, 0, -1]
            
            // Add a rotation animation
            cubeEntity.generateCollisionShapes(recursive: true)
            cubeEntity.components.set(RotationComponent())
            
            // Create an anchor to place the cube in AR space
            let anchor = AnchorEntity(.world(transform: matrix_identity_float4x4))
            anchor.addChild(cubeEntity)
            
            // Add the anchor to the RealityKit scene
            content.add(anchor)
        }
    }
}

// Custom component for rotation animation
struct RotationComponent: Component {
    init() {
        // Register the component with RealityKit
        RealityKit.ComponentRegistry.register(componentType: Self.self)
    }
    
    // Define the update logic for rotation
    func update(entity: Entity, time: Double) {
        let angle = Float(time * .pi / 2) // Rotate 90 degrees per second
        entity.transform.rotation = simd_quatf(angle: angle, axis: [0, 1, 0]) // Rotate around Y-axis
    }
}

#Preview {
    ContentView()
}
