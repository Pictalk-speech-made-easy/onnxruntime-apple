// swift-tools-version: 5.9
// Microsoft's onnxruntime-swift-package-manager (MIT), rehosted: the original repository and
// download.onnxruntime.ai went offline in November 2026.
import PackageDescription

let package = Package(
    name: "onnxruntime",
    platforms: [.iOS(.v15), .macOS(.v14)],
    products: [
        .library(name: "onnxruntime", type: .static, targets: ["OnnxRuntimeBindings"]),
    ],
    targets: [
        .target(
            name: "OnnxRuntimeBindings",
            dependencies: ["onnxruntime"],
            path: "objectivec",
            cxxSettings: [.define("SPM_BUILD")]
        ),
        .binaryTarget(
            name: "onnxruntime",
            url: "https://github.com/Pictalk-speech-made-easy/onnxruntime-apple/releases/download/1.27.0/pod-archive-onnxruntime-c-1.27.0.zip",
            checksum: "9b67bf302a364414061c7a6db04b62900dbf4ef6036eb12604319437b3916e55"
        ),
    ],
    cxxLanguageStandard: .cxx17
)
