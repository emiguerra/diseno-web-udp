import Foundation
import Vision
import AppKit

let args = Array(CommandLine.arguments.dropFirst())
for path in args {
    guard let img = NSImage(contentsOfFile: path),
          let cg = img.cgImage(forProposedRect: nil, context: nil, hints: nil) else {
        print("\(path)\tERROR"); continue
    }
    let req = VNDetectFaceLandmarksRequest()
    let handler = VNImageRequestHandler(cgImage: cg, options: [:])
    try? handler.perform([req])
    let w = Double(cg.width), h = Double(cg.height)
    guard let obs = req.results as? [VNFaceObservation], let f = obs.max(by: {$0.boundingBox.width < $1.boundingBox.width}) else {
        print("\(path)\tNOFACE\t\(Int(w))x\(Int(h))"); continue
    }
    let b = f.boundingBox   // normalizado, origen abajo-izquierda
    // centro de la cara en coordenadas de imagen (origen arriba-izquierda), normalizado
    let fx = b.midX
    let fy = 1.0 - b.midY
    print(String(format:"%@\t%dx%d\tfx=%.4f\tfy=%.4f\tfw=%.4f\tfh=%.4f", (path as NSString).lastPathComponent, Int(w), Int(h), fx, fy, b.width, b.height))
}
