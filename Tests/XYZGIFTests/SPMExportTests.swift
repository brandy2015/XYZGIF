import ImageIO
import UniformTypeIdentifiers
import UIKit
import XCTest
@testable import XYZGIF

final class SPMExportTests: XCTestCase {
    @MainActor func testSyntheticGIFExportsMP4AndCompletesOnMain() throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString, isDirectory: true)
        try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: root) }
        let input = root.appendingPathComponent("test.gif")
        let output = root.appendingPathComponent("test.mp4")
        let destination = try XCTUnwrap(CGImageDestinationCreateWithURL(input as CFURL, UTType.gif.identifier as CFString, 2, nil))
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: 64, height: 64))
        for color in [UIColor.red, UIColor.blue] {
            let image = renderer.image { context in
                color.setFill()
                context.fill(CGRect(x: 0, y: 0, width: 64, height: 64))
            }
            let frame = try XCTUnwrap(image.cgImage)
            CGImageDestinationAddImage(destination, frame, [
                kCGImagePropertyGIFDictionary: [kCGImagePropertyGIFDelayTime: 0.15]
            ] as CFDictionary)
        }
        XCTAssertTrue(CGImageDestinationFinalize(destination))
        let finished = expectation(description: "Finish MP4 export")
        XCTAssertTrue(XYZGIF().createVideo(DataURL: input, ToURL: output) {
            XCTAssertTrue(Thread.isMainThread)
            XCTAssertGreaterThan((try? Data(contentsOf: output).count) ?? 0, 0)
            finished.fulfill()
        })
        wait(for: [finished], timeout: 12)
    }
}
