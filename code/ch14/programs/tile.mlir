// ANCHOR: copy
func.func @turn(%a: memref<512x512xf32>, %b: memref<512x512xf32>) {
  affine.for %i = 0 to 512 {
    affine.for %j = 0 to 512 {
      %x = affine.load %a[%i, %j] : memref<512x512xf32>
      affine.store %x, %b[%j, %i] : memref<512x512xf32>
    }
  }
  return
}
// ANCHOR_END: copy
