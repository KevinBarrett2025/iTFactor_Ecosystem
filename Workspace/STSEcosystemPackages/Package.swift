// swift-tools-version: 6.0
import PackageDescription

struct ModuleSpec {
    let name: String
    let dependencies: [String]
}

let modules: [ModuleSpec] = [
    ModuleSpec(name: "STSDomain", dependencies: []),
    ModuleSpec(name: "STSPersistence", dependencies: ["STSDomain"]),
    ModuleSpec(name: "STSSecurity", dependencies: ["STSDomain"]),
    ModuleSpec(name: "STSCloud", dependencies: ["STSDomain", "STSSecurity"]),
    ModuleSpec(name: "STSScriptCore", dependencies: ["STSDomain"]),
    ModuleSpec(name: "STSRealtime", dependencies: ["STSDomain", "STSSecurity"]),
    ModuleSpec(name: "STSMediaGraph", dependencies: ["STSDomain", "STSPersistence"]),
    ModuleSpec(name: "STSRenderCore", dependencies: ["STSDomain", "STSSecurity"]),
    ModuleSpec(name: "STSSmartFillCore", dependencies: ["STSDomain", "STSSecurity"]),
    ModuleSpec(name: "STSAudioCore", dependencies: ["STSDomain"]),
    ModuleSpec(name: "STSVisionCore", dependencies: ["STSDomain"]),
    ModuleSpec(
        name: "STSPlatformAdapters",
        dependencies: [
            "STSDomain",
            "STSPersistence",
            "STSSecurity",
            "STSCloud",
            "STSScriptCore",
            "STSRealtime",
            "STSMediaGraph",
            "STSRenderCore",
            "STSSmartFillCore",
            "STSAudioCore",
            "STSVisionCore",
        ]
    ),
    ModuleSpec(name: "STSUIFoundation", dependencies: ["STSDomain", "STSScriptCore"]),
]

let package = Package(
    name: "STSEcosystemPackages",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
        .watchOS(.v10),
    ],
    products: modules.map { module in
        .library(name: module.name, targets: [module.name])
    },
    targets: modules.flatMap { module in
        [
            .target(
                name: module.name,
                dependencies: module.dependencies.map { dependency in
                    .target(name: dependency)
                }
            ),
            .testTarget(
                name: "\(module.name)Tests",
                dependencies: [
                    .target(name: module.name),
                ]
            ),
        ]
    }
)
