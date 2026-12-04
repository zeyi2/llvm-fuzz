; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+zfinx -O0 -code-model=small
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x i16> zeroinitializer
@G.1 = global <4 x i16> splat (i16 1)

; Function Attrs: nounwind
declare <1 x i32> @clmul_v1i32(<1 x i32>, <1 x i32>) #0

; Function Attrs: nounwind
declare <2 x i32> @clmul_v2i32(<2 x i32>, <2 x i32>) #0

; Function Attrs: nounwind
declare <4 x i32> @clmul_v4i32(<4 x i32>, <4 x i32>) #0

; Function Attrs: nounwind
declare <8 x i32> @clmul_v8i32(<8 x i32>, <8 x i32>) #0

; Function Attrs: nounwind
declare <16 x i32> @clmul_v16i32(<16 x i32>, <16 x i32>) #0

; Function Attrs: nounwind
define <1 x i64> @clmul_v1i64(<1 x i64> %x, <1 x i64> %y) #0 {
  %a = call <1 x i64> @llvm.clmul.v1i64(<1 x i64> %x, <1 x i64> %y)
  store <1 x i64> %a, ptr poison, align 8
  ret <1 x i64> %a
}

; Function Attrs: nounwind
declare <2 x i64> @clmul_v2i64(<2 x i64>, <2 x i64>) #0

; Function Attrs: nounwind
declare <4 x i64> @clmul_v4i64(<4 x i64>, <4 x i64>) #0

; Function Attrs: nounwind
declare <8 x i64> @clmul_v8i64(<8 x i64>, <8 x i64>) #0

; Function Attrs: nounwind
declare <4 x i8> @clmul_v4i8(<4 x i8>, <4 x i8>) #0

; Function Attrs: nounwind
declare <4 x i16> @clmul_v4i16(<4 x i16>, <4 x i16>) #0

; Function Attrs: nounwind
define <4 x i8> @clmulr_v4i8(<4 x i8> %a, <4 x i8> %b) #0 {
  %LGV = load <4 x i16>, ptr @G, align 8
  %a.ext = zext <4 x i8> %a to <4 x i16>
  %b.ext = zext <4 x i8> %b to <4 x i16>
  %clmul = call <4 x i16> @llvm.clmul.v4i16(<4 x i16> %a.ext, <4 x i16> %b.ext)
  %res.ext = lshr <4 x i16> %clmul, splat (i16 7)
  %res = trunc <4 x i16> %res.ext to <4 x i8>
  %B = sdiv <4 x i16> %res.ext, %LGV
  store <4 x i16> %B, ptr @G.1, align 8
  ret <4 x i8> %res
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i32> @llvm.clmul.v16i32(<16 x i32>, <16 x i32>) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <1 x i32> @llvm.clmul.v1i32(<1 x i32>, <1 x i32>) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <1 x i64> @llvm.clmul.v1i64(<1 x i64>, <1 x i64>) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x i32> @llvm.clmul.v2i32(<2 x i32>, <2 x i32>) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x i64> @llvm.clmul.v2i64(<2 x i64>, <2 x i64>) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i16> @llvm.clmul.v4i16(<4 x i16>, <4 x i16>) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i32> @llvm.clmul.v4i32(<4 x i32>, <4 x i32>) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i64> @llvm.clmul.v4i64(<4 x i64>, <4 x i64>) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i8> @llvm.clmul.v4i8(<4 x i8>, <4 x i8>) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i32> @llvm.clmul.v8i32(<8 x i32>, <8 x i32>) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i64> @llvm.clmul.v8i64(<8 x i64>, <8 x i64>) #1

attributes #0 = { nounwind }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
