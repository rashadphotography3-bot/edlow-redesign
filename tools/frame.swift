// Saves frames of a video as JPEGs using macOS's built-in AVFoundation.
// Usage: swift tools/frame.swift <video> <out-folder> <seconds>...
import AVFoundation
import AppKit

let args = CommandLine.arguments
let asset = AVURLAsset(url: URL(fileURLWithPath: args[1]))
let gen = AVAssetImageGenerator(asset: asset)
gen.appliesPreferredTrackTransform = true
gen.requestedTimeToleranceBefore = .zero
gen.requestedTimeToleranceAfter = .zero
for s in args.dropFirst(3) {
    guard let secs = Double(s) else { continue }
    do {
        let cg = try gen.copyCGImage(at: CMTime(seconds: secs, preferredTimescale: 600), actualTime: nil)
        let rep = NSBitmapImageRep(cgImage: cg)
        if let data = rep.representation(using: .jpeg, properties: [.compressionFactor: 0.86]) {
            let out = URL(fileURLWithPath: args[2]).appendingPathComponent("f\(s).jpg")
            try data.write(to: out)
            print("saved \(out.lastPathComponent) \(cg.width)x\(cg.height)")
        }
    } catch { print("failed at \(s): \(error)") }
}
