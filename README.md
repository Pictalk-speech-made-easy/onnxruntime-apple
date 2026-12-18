# ONNX Runtime 1.27.0 for iOS and macOS, rehosted

Microsoft's `onnxruntime-swift-package-manager` repository and `download.onnxruntime.ai` went offline in
November 2026, taking the Swift package and the `onnxruntime-c` / `onnxruntime-objc` pod archives with them.
This repository serves the same ONNX Runtime 1.27.0 binaries and Objective-C bindings, unchanged, under
Microsoft's MIT licence. It is not affiliated with Microsoft.

The archives in the `1.27.0` release were repacked from the pods CocoaPods downloaded from
download.onnxruntime.ai before it went offline.

## Swift Package Manager

```swift
.package(url: "https://github.com/Pictalk-speech-made-easy/onnxruntime-apple.git", exact: "1.27.0"),
// target dependency
.product(name: "onnxruntime", package: "onnxruntime-apple"),
```

The module is `OnnxRuntimeBindings`, as in Microsoft's package.

## CocoaPods

The trunk podspecs still point at download.onnxruntime.ai, so override both pods in the Podfile:

```ruby
pod 'onnxruntime-c', :podspec => 'https://raw.githubusercontent.com/Pictalk-speech-made-easy/onnxruntime-apple/1.27.0/onnxruntime-c.podspec.json'
pod 'onnxruntime-objc', :podspec => 'https://raw.githubusercontent.com/Pictalk-speech-made-easy/onnxruntime-apple/1.27.0/onnxruntime-objc.podspec.json'
```

## Archives

| File | SHA-256 |
|---|---|
| `pod-archive-onnxruntime-c-1.27.0.zip` | `9b67bf302a364414061c7a6db04b62900dbf4ef6036eb12604319437b3916e55` |
| `pod-archive-onnxruntime-objc-1.27.0.zip` | `33873374476c3938c92d32076963423cde400ca7bc27328a20ae999c31515fbf` |
