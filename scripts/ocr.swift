import Foundation
import Vision
import AppKit
// Build once:  swiftc -O ocr.swift -o ocr
// usage: ocr <outdir> <img>...   writes <outdir>/<basename>.txt, one line per text observation, sorted top-to-bottom
let args = CommandLine.arguments
let outdir = args[1]
for path in args.dropFirst(2) {
    let out = outdir + "/" + (path as NSString).lastPathComponent + ".txt"
    if FileManager.default.fileExists(atPath: out) { continue }
    guard let img = NSImage(contentsOfFile: path), let cg = img.cgImage(forProposedRect: nil, context: nil, hints: nil) else { continue }
    let req = VNRecognizeTextRequest()
    req.recognitionLevel = .accurate
    req.usesLanguageCorrection = false
    try? VNImageRequestHandler(cgImage: cg, options: [:]).perform([req])
    let obs = (req.results ?? []).sorted { $0.boundingBox.midY > $1.boundingBox.midY }
    let lines = obs.compactMap { o -> String? in
        guard let t = o.topCandidates(1).first else { return nil }
        return String(format: "%.3f\t%.3f\t%@", 1 - o.boundingBox.midY, o.boundingBox.minX, t.string)
    }
    try? lines.joined(separator: "\n").write(toFile: out, atomically: true, encoding: .utf8)
}
