; isel-diff-config: -mtriple=riscv64 -target-abi=lp64d -verify-machineinstrs -mattr=+v,+m -O3 -code-model=medium
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global double 1.000000e+00
@G.1 = global double 4.200000e+01

declare <vscale x 1 x i8> @vp_ctpop_nxv1i8(<vscale x 1 x i8>, <vscale x 1 x i1>, i32 zeroext)

define <vscale x 1 x i8> @vp_ctpop_nxv1i8_unmasked(<vscale x 1 x i8> %va, i32 zeroext %evl) {
  %C = icmp ne i8 127, 42
  %v = call <vscale x 1 x i8> @llvm.ctpop.nxv1i8(<vscale x 1 x i8> %va)
  store i1 %C, ptr poison, align 1
  ret <vscale x 1 x i8> %v
}

declare <vscale x 2 x i8> @vp_ctpop_nxv2i8(<vscale x 2 x i8>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i8> @vp_ctpop_nxv2i8_unmasked(<vscale x 2 x i8>, i32 zeroext)

declare <vscale x 4 x i8> @vp_ctpop_nxv4i8(<vscale x 4 x i8>, <vscale x 4 x i1>, i32 zeroext)

declare <vscale x 4 x i8> @vp_ctpop_nxv4i8_unmasked(<vscale x 4 x i8>, i32 zeroext)

declare <vscale x 8 x i8> @vp_ctpop_nxv8i8(<vscale x 8 x i8>, <vscale x 8 x i1>, i32 zeroext)

declare <vscale x 8 x i8> @vp_ctpop_nxv8i8_unmasked(<vscale x 8 x i8>, i32 zeroext)

declare <vscale x 16 x i8> @vp_ctpop_nxv16i8(<vscale x 16 x i8>, <vscale x 16 x i1>, i32 zeroext)

declare <vscale x 16 x i8> @vp_ctpop_nxv16i8_unmasked(<vscale x 16 x i8>, i32 zeroext)

declare <vscale x 32 x i8> @vp_ctpop_nxv32i8(<vscale x 32 x i8>, <vscale x 32 x i1>, i32 zeroext)

declare <vscale x 32 x i8> @vp_ctpop_nxv32i8_unmasked(<vscale x 32 x i8>, i32 zeroext)

declare <vscale x 64 x i8> @vp_ctpop_nxv64i8(<vscale x 64 x i8>, <vscale x 64 x i1>, i32 zeroext)

declare <vscale x 64 x i8> @vp_ctpop_nxv64i8_unmasked(<vscale x 64 x i8>, i32 zeroext)

declare <vscale x 1 x i16> @vp_ctpop_nxv1i16(<vscale x 1 x i16>, <vscale x 1 x i1>, i32 zeroext)

declare <vscale x 1 x i16> @vp_ctpop_nxv1i16_unmasked(<vscale x 1 x i16>, i32 zeroext)

define <vscale x 2 x i16> @vp_ctpop_nxv2i16(<vscale x 2 x i16> %va, <vscale x 2 x i1> %m, i32 zeroext %evl) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %C = fcmp ule double 0.000000e+00, f0x7FEFFFFFFFFFFFFF
  %v = call <vscale x 2 x i16> @llvm.ctpop.nxv2i16(<vscale x 2 x i16> %va)
  store i1 %C, ptr poison, align 1
  %C1 = icmp sgt i1 %C, %C
  store i1 %C1, ptr %A, align 1
  ret <vscale x 2 x i16> %v
}

declare <vscale x 2 x i16> @vp_ctpop_nxv2i16_unmasked(<vscale x 2 x i16>, i32 zeroext)

declare <vscale x 4 x i16> @vp_ctpop_nxv4i16(<vscale x 4 x i16>, <vscale x 4 x i1>, i32 zeroext)

declare <vscale x 4 x i16> @vp_ctpop_nxv4i16_unmasked(<vscale x 4 x i16>, i32 zeroext)

declare <vscale x 8 x i16> @vp_ctpop_nxv8i16(<vscale x 8 x i16>, <vscale x 8 x i1>, i32 zeroext)

declare <vscale x 8 x i16> @vp_ctpop_nxv8i16_unmasked(<vscale x 8 x i16>, i32 zeroext)

declare <vscale x 16 x i16> @vp_ctpop_nxv16i16(<vscale x 16 x i16>, <vscale x 16 x i1>, i32 zeroext)

declare <vscale x 16 x i16> @vp_ctpop_nxv16i16_unmasked(<vscale x 16 x i16>, i32 zeroext)

declare <vscale x 32 x i16> @vp_ctpop_nxv32i16(<vscale x 32 x i16>, <vscale x 32 x i1>, i32 zeroext)

declare <vscale x 32 x i16> @vp_ctpop_nxv32i16_unmasked(<vscale x 32 x i16>, i32 zeroext)

declare <vscale x 1 x i32> @vp_ctpop_nxv1i32(<vscale x 1 x i32>, <vscale x 1 x i1>, i32 zeroext)

declare <vscale x 1 x i32> @vp_ctpop_nxv1i32_unmasked(<vscale x 1 x i32>, i32 zeroext)

declare <vscale x 2 x i32> @vp_ctpop_nxv2i32(<vscale x 2 x i32>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i32> @vp_ctpop_nxv2i32_unmasked(<vscale x 2 x i32>, i32 zeroext)

declare <vscale x 4 x i32> @vp_ctpop_nxv4i32(<vscale x 4 x i32>, <vscale x 4 x i1>, i32 zeroext)

declare <vscale x 4 x i32> @vp_ctpop_nxv4i32_unmasked(<vscale x 4 x i32>, i32 zeroext)

declare <vscale x 8 x i32> @vp_ctpop_nxv8i32(<vscale x 8 x i32>, <vscale x 8 x i1>, i32 zeroext)

declare <vscale x 8 x i32> @vp_ctpop_nxv8i32_unmasked(<vscale x 8 x i32>, i32 zeroext)

declare <vscale x 16 x i32> @vp_ctpop_nxv16i32(<vscale x 16 x i32>, <vscale x 16 x i1>, i32 zeroext)

declare <vscale x 16 x i32> @vp_ctpop_nxv16i32_unmasked(<vscale x 16 x i32>, i32 zeroext)

declare <vscale x 1 x i64> @vp_ctpop_nxv1i64(<vscale x 1 x i64>, <vscale x 1 x i1>, i32 zeroext)

declare <vscale x 1 x i64> @vp_ctpop_nxv1i64_unmasked(<vscale x 1 x i64>, i32 zeroext)

declare <vscale x 2 x i64> @vp_ctpop_nxv2i64(<vscale x 2 x i64>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i64> @vp_ctpop_nxv2i64_unmasked(<vscale x 2 x i64>, i32 zeroext)

declare <vscale x 4 x i64> @vp_ctpop_nxv4i64(<vscale x 4 x i64>, <vscale x 4 x i1>, i32 zeroext)

declare <vscale x 4 x i64> @vp_ctpop_nxv4i64_unmasked(<vscale x 4 x i64>, i32 zeroext)

declare <vscale x 7 x i64> @vp_ctpop_nxv7i64(<vscale x 7 x i64>, <vscale x 7 x i1>, i32 zeroext)

declare <vscale x 7 x i64> @vp_ctpop_nxv7i64_unmasked(<vscale x 7 x i64>, i32 zeroext)

declare <vscale x 8 x i64> @vp_ctpop_nxv8i64(<vscale x 8 x i64>, <vscale x 8 x i1>, i32 zeroext)

declare <vscale x 8 x i64> @vp_ctpop_nxv8i64_unmasked(<vscale x 8 x i64>, i32 zeroext)

declare <vscale x 16 x i64> @vp_ctpop_nxv16i64(<vscale x 16 x i64>, <vscale x 16 x i1>, i32 zeroext)

define <vscale x 16 x i64> @vp_ctpop_nxv16i64_unmasked(<vscale x 16 x i64> %va, i32 zeroext %evl) {
  %B = ashr <vscale x 16 x i64> %va, zeroinitializer
  ret <vscale x 16 x i64> %B
}

define <vscale x 1 x i9> @vp_ctpop_nxv1i9(<vscale x 1 x i9> %va, <vscale x 1 x i1> %m, i32 zeroext %evl) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV1 = load double, ptr @G.1, align 8
  %LGV = load double, ptr @G, align 8
  %C = fcmp ogt double %LGV, %LGV1
  %v = call <vscale x 1 x i9> @llvm.ctpop.nxv1i9(<vscale x 1 x i9> %va)
  store i1 %C, ptr %A, align 1
  ret <vscale x 1 x i9> %v
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 16 x i16> @llvm.ctpop.nxv16i16(<vscale x 16 x i16>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 16 x i32> @llvm.ctpop.nxv16i32(<vscale x 16 x i32>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 16 x i64> @llvm.ctpop.nxv16i64(<vscale x 16 x i64>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 16 x i8> @llvm.ctpop.nxv16i8(<vscale x 16 x i8>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 1 x i16> @llvm.ctpop.nxv1i16(<vscale x 1 x i16>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 1 x i32> @llvm.ctpop.nxv1i32(<vscale x 1 x i32>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 1 x i64> @llvm.ctpop.nxv1i64(<vscale x 1 x i64>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 1 x i8> @llvm.ctpop.nxv1i8(<vscale x 1 x i8>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 1 x i9> @llvm.ctpop.nxv1i9(<vscale x 1 x i9>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 2 x i16> @llvm.ctpop.nxv2i16(<vscale x 2 x i16>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 2 x i32> @llvm.ctpop.nxv2i32(<vscale x 2 x i32>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 2 x i64> @llvm.ctpop.nxv2i64(<vscale x 2 x i64>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 2 x i8> @llvm.ctpop.nxv2i8(<vscale x 2 x i8>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 32 x i16> @llvm.ctpop.nxv32i16(<vscale x 32 x i16>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 32 x i8> @llvm.ctpop.nxv32i8(<vscale x 32 x i8>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 4 x i16> @llvm.ctpop.nxv4i16(<vscale x 4 x i16>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 4 x i32> @llvm.ctpop.nxv4i32(<vscale x 4 x i32>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 4 x i64> @llvm.ctpop.nxv4i64(<vscale x 4 x i64>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 4 x i8> @llvm.ctpop.nxv4i8(<vscale x 4 x i8>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 64 x i8> @llvm.ctpop.nxv64i8(<vscale x 64 x i8>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 7 x i64> @llvm.ctpop.nxv7i64(<vscale x 7 x i64>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 8 x i16> @llvm.ctpop.nxv8i16(<vscale x 8 x i16>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 8 x i32> @llvm.ctpop.nxv8i32(<vscale x 8 x i32>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 8 x i64> @llvm.ctpop.nxv8i64(<vscale x 8 x i64>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 8 x i8> @llvm.ctpop.nxv8i8(<vscale x 8 x i8>) #0

attributes #0 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
