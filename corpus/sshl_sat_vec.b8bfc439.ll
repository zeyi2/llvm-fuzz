; isel-diff-config: -mtriple=riscv64 -mattr=+zfinx -O2 -code-model=small -verify-machineinstrs
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <16 x i8> splat (i8 -128)
@G.1 = global <8 x i16> splat (i16 -32768)
@G.2 = global <8 x i1> zeroinitializer

; Function Attrs: nounwind
declare <2 x i64> @vec_v2i64(<2 x i64>, <2 x i64>) #0

; Function Attrs: nounwind
declare <4 x i32> @vec_v4i32(<4 x i32>, <4 x i32>) #0

; Function Attrs: nounwind
define <8 x i16> @vec_v8i16(<8 x i16> %x, <8 x i16> %y) #0 {
  %A = alloca <8 x i16>, align 16
  store <8 x i16> poison, ptr %A, align 16
  %LGV = load <8 x i16>, ptr @G.1, align 16
  %C = icmp sle <8 x i16> %x, %LGV
  %B = add <8 x i16> %y, splat (i16 256)
  %tmp = call <8 x i16> @llvm.sshl.sat.v8i16(<8 x i16> %x, <8 x i16> %y)
  store <8 x i1> %C, ptr @G.2, align 1
  store <8 x i16> %B, ptr %A, align 16
  ret <8 x i16> %tmp
}

; Function Attrs: nounwind
define <16 x i8> @vec_v16i8(<16 x i8> %x, <16 x i8> %y) #0 {
  %tmp = call <16 x i8> @llvm.sshl.sat.v16i8(<16 x i8> %x, <16 x i8> %y)
  %B = udiv <16 x i8> %tmp, %x
  store <16 x i8> %B, ptr @G, align 16
  ret <16 x i8> %tmp
}

; Function Attrs: nounwind
declare <vscale x 2 x i64> @vec_nxv2i64(<vscale x 2 x i64>, <vscale x 2 x i64>) #0

; Function Attrs: nounwind
declare <vscale x 4 x i32> @vec_nxv4i32(<vscale x 4 x i32>, <vscale x 4 x i32>) #0

; Function Attrs: nounwind
declare <vscale x 8 x i16> @vec_nxv8i16(<vscale x 8 x i16>, <vscale x 8 x i16>) #0

; Function Attrs: nounwind
declare <vscale x 16 x i8> @vec_nxv16i8(<vscale x 16 x i8>, <vscale x 16 x i8>) #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 16 x i8> @llvm.sshl.sat.nxv16i8(<vscale x 16 x i8>, <vscale x 16 x i8>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 2 x i64> @llvm.sshl.sat.nxv2i64(<vscale x 2 x i64>, <vscale x 2 x i64>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 4 x i32> @llvm.sshl.sat.nxv4i32(<vscale x 4 x i32>, <vscale x 4 x i32>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 8 x i16> @llvm.sshl.sat.nxv8i16(<vscale x 8 x i16>, <vscale x 8 x i16>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i8> @llvm.sshl.sat.v16i8(<16 x i8>, <16 x i8>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x i64> @llvm.sshl.sat.v2i64(<2 x i64>, <2 x i64>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i32> @llvm.sshl.sat.v4i32(<4 x i32>, <4 x i32>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i16> @llvm.sshl.sat.v8i16(<8 x i16>, <8 x i16>) #1

attributes #0 = { nounwind }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
