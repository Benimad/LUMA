import AppKit
let args = CommandLine.arguments
let dir = args[1]; let out = args[2]
let files = try! FileManager.default.contentsOfDirectory(atPath: dir).filter{ $0.hasSuffix(".png") }.sorted()
let cols = 4, rows = 2, w = 288, h = 636, pad = 22
var idx = 0, sheet = 0
while idx < files.count {
  let W = cols*w, H = rows*(h+pad)
  let img = NSImage(size: NSSize(width: W, height: H))
  img.lockFocus()
  NSColor.white.setFill(); NSRect(x:0,y:0,width:W,height:H).fill()
  for r in 0..<rows { for c in 0..<cols {
    guard idx < files.count else { break }
    let f = files[idx]; idx += 1
    if let im = NSImage(contentsOfFile: dir + "/" + f) {
      let y = H - (r+1)*(h+pad)
      im.draw(in: NSRect(x: c*w, y: y, width: w-4, height: h))
      let label = f.replacingOccurrences(of: "f_", with: "").replacingOccurrences(of: ".png", with: "")
      (label as NSString).draw(at: NSPoint(x: c*w+4, y: y+h+3), withAttributes: [.font: NSFont.boldSystemFont(ofSize: 15), .foregroundColor: NSColor.red])
    }
  }}
  img.unlockFocus()
  let rep = NSBitmapImageRep(data: img.tiffRepresentation!)!
  try! rep.representation(using: .jpeg, properties: [.compressionFactor: 0.75])!.write(to: URL(fileURLWithPath: String(format: "%@/s_%02d.jpg", out, sheet)))
  sheet += 1
}
print(sheet)
