// swift-tools-version: 6.0
import PackageDescription
let package = Package(name: "Booking", targets: [
    .target(name: "Booking"),
    .executableTarget(name: "BookingCLI", dependencies: ["Booking"]),
    .testTarget(name: "BookingTests", dependencies: ["Booking"])
])
