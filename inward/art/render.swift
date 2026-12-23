// usage: render first last step total spp passes scale out.raw   -> RGBA8 frames, 320x136 (times scale)
import Metal
import Foundation
let a = CommandLine.arguments.dropFirst().map{$0}
let dir = URL(fileURLWithPath: CommandLine.arguments[0]).deletingLastPathComponent().deletingLastPathComponent()
let d = MTLCreateSystemDefaultDevice()!, q = d.makeCommandQueue()!
let lib: MTLLibrary
do { lib = try d.makeLibrary(source: String(contentsOf: dir.appendingPathComponent("worlds.metal"), encoding: .utf8), options: nil) } catch { print(error); exit(1) }
let ps = try! d.makeComputePipelineState(function: lib.makeFunction(name: "render")!)
struct U { var frame: Float; var total: Float; var w, h, spp, seed: UInt32 }
let (f0,f1,st,tot,spp,passes,sc) = (Int(a[0])!,Int(a[1])!,Int(a[2])!,Float(a[3])!,UInt32(a[4])!,Int(a[5])!,Int(a[6])!)
let W = 320*sc, H = 136*sc
let td = MTLTextureDescriptor.texture2DDescriptor(pixelFormat: .rgba16Float, width: W, height: H, mipmapped: false); td.usage = [.shaderWrite,.shaderRead]; td.storageMode = .shared
FileManager.default.createFile(atPath: a[7], contents: nil); let fh = FileHandle(forWritingAtPath: a[7])!
let t0 = Date()
for f in stride(from: f0, to: f1, by: st) { autoreleasepool {
  var acc = [Float](repeating: 0, count: W*H*4)
  for p in 0..<passes { var tries = 0; while true {
    let tx = d.makeTexture(descriptor: td)!; var u = U(frame: Float(f), total: tot, w: UInt32(W), h: UInt32(H), spp: spp, seed: UInt32(p))
    let cb = q.makeCommandBuffer()!, e = cb.makeComputeCommandEncoder()!
    e.setComputePipelineState(ps); e.setTexture(tx, index: 0); e.setBytes(&u, length: MemoryLayout<U>.stride, index: 0)
    e.dispatchThreadgroups(MTLSize(width: (W+7)/8, height: (H+7)/8, depth: 1), threadsPerThreadgroup: MTLSize(width: 8, height: 8, depth: 1)); e.endEncoding(); cb.commit(); cb.waitUntilCompleted()
    if let er = cb.error { tries += 1; if tries > 8 { print("GPU error frame \(f):", er); exit(2) }; usleep(200_000); continue }
    var h = [Float16](repeating: 0, count: W*H*4); tx.getBytes(&h, bytesPerRow: W*8, from: MTLRegionMake2D(0,0,W,H), mipmapLevel: 0)
    for i in 0..<acc.count { acc[i] += Float(h[i]) }; break }
  }
  let k = 255/Float(passes); fh.write(Data(acc.map{ UInt8(max(0,min(255,$0*k))) })) } }
print(String(format: "%.1f s", Date().timeIntervalSince(t0)))
