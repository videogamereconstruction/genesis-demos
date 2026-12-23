// usage: render scale out.f32   -> float RGBA (surface direction, depth) at 320x176 times scale
import Metal
import Foundation
let a = CommandLine.arguments, dir = URL(fileURLWithPath: a[0]).deletingLastPathComponent().deletingLastPathComponent()
let d = MTLCreateSystemDefaultDevice()!, q = d.makeCommandQueue()!, lib: MTLLibrary
do { lib = try d.makeLibrary(source: String(contentsOf: dir.appendingPathComponent("face.metal"), encoding: .utf8), options: nil) } catch { print(error); exit(1) }
let ps = try! d.makeComputePipelineState(function: lib.makeFunction(name: "render")!), s = Int(a[1])!, W = 320*s, H = 176*s
let td = MTLTextureDescriptor.texture2DDescriptor(pixelFormat: .rgba32Float, width: W, height: H, mipmapped: false); td.usage = [.shaderWrite]; td.storageMode = .shared
let tx = d.makeTexture(descriptor: td)!; var u = SIMD4<UInt32>(UInt32(W), UInt32(H), 0, 0); let cb = q.makeCommandBuffer()!, e = cb.makeComputeCommandEncoder()!
e.setComputePipelineState(ps); e.setTexture(tx, index: 0); e.setBytes(&u, length: 16, index: 0); e.dispatchThreadgroups(MTLSize(width: W/8, height: H/8, depth: 1), threadsPerThreadgroup: MTLSize(width: 8, height: 8, depth: 1)); e.endEncoding(); cb.commit(); cb.waitUntilCompleted()
if let er = cb.error { print("GPU error", er); exit(2) }
var h = [Float](repeating: 0, count: W*H*4); tx.getBytes(&h, bytesPerRow: W*16, from: MTLRegionMake2D(0,0,W,H), mipmapLevel: 0)
h.withUnsafeBytes { try! Data($0).write(to: URL(fileURLWithPath: a[2])) }
