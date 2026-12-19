; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+zdinx -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global double 4.940660e-324
@G.1 = global i1 false
@G.2 = global <8 x i1> zeroinitializer

declare <2 x i8> @usub_v2i8_vv(<2 x i8>, <2 x i8>)

declare <2 x i8> @usub_v2i8_vx(<2 x i8>, i8)

declare <2 x i8> @usub_v2i8_vi(<2 x i8>)

declare <4 x i8> @usub_v4i8_vv(<4 x i8>, <4 x i8>)

declare <4 x i8> @usub_v4i8_vx(<4 x i8>, i8)

declare <4 x i8> @usub_v4i8_vi(<4 x i8>)

declare <8 x i8> @usub_v8i8_vv(<8 x i8>, <8 x i8>)

define <8 x i8> @usub_v8i8_vx(<8 x i8> %va, i8 %b) {
  %elt.head = insertelement <8 x i8> poison, i8 %b, i32 0
  %vb = shufflevector <8 x i8> %elt.head, <8 x i8> poison, <8 x i32> zeroinitializer
  %C = icmp uge <8 x i8> %va, splat (i8 42)
  %v = call <8 x i8> @llvm.usub.sat.v8i8(<8 x i8> %va, <8 x i8> %vb)
  store <8 x i1> %C, ptr @G.2, align 1
  ret <8 x i8> %v
}

declare <8 x i8> @usub_v8i8_vi(<8 x i8>)

declare <16 x i8> @usub_v16i8_vv(<16 x i8>, <16 x i8>)

declare <16 x i8> @usub_v16i8_vx(<16 x i8>, i8)

declare <16 x i8> @usub_v16i8_vi(<16 x i8>)

declare <2 x i16> @usub_v2i16_vv(<2 x i16>, <2 x i16>)

declare <2 x i16> @usub_v2i16_vx(<2 x i16>, i16)

declare <2 x i16> @usub_v2i16_vi(<2 x i16>)

declare <4 x i16> @usub_v4i16_vv(<4 x i16>, <4 x i16>)

declare <4 x i16> @usub_v4i16_vx(<4 x i16>, i16)

declare <4 x i16> @usub_v4i16_vi(<4 x i16>)

declare <8 x i16> @usub_v8i16_vv(<8 x i16>, <8 x i16>)

declare <8 x i16> @usub_v8i16_vx(<8 x i16>, i16)

declare <8 x i16> @usub_v8i16_vi(<8 x i16>)

declare <16 x i16> @usub_v16i16_vv(<16 x i16>, <16 x i16>)

declare <16 x i16> @usub_v16i16_vx(<16 x i16>, i16)

define <16 x i16> @usub_v16i16_vi(<16 x i16> %va) {
  %v = call <16 x i16> @llvm.usub.sat.v16i16(<16 x i16> %va, <16 x i16> splat (i16 2))
  %B = udiv <16 x i16> %v, %va
  ret <16 x i16> %B
}

declare <2 x i32> @usub_v2i32_vv(<2 x i32>, <2 x i32>)

declare <2 x i32> @usub_v2i32_vx(<2 x i32>, i32)

declare <2 x i32> @usub_v2i32_vi(<2 x i32>)

declare <4 x i32> @usub_v4i32_vv(<4 x i32>, <4 x i32>)

define <4 x i32> @usub_v4i32_vx(<4 x i32> %va, i32 %b) {
  %LGV = load double, ptr @G, align 8
  %C = fcmp ogt double %LGV, 4.940660e-324
  %elt.head = insertelement <4 x i32> poison, i32 %b, i32 0
  %vb = shufflevector <4 x i32> %elt.head, <4 x i32> poison, <4 x i32> zeroinitializer
  %v = call <4 x i32> @llvm.usub.sat.v4i32(<4 x i32> %va, <4 x i32> %vb)
  store i1 %C, ptr @G.1, align 1
  ret <4 x i32> %v
}

declare <4 x i32> @usub_v4i32_vi(<4 x i32>)

declare <8 x i32> @usub_v8i32_vv(<8 x i32>, <8 x i32>)

declare <8 x i32> @usub_v8i32_vx(<8 x i32>, i32)

declare <8 x i32> @usub_v8i32_vi(<8 x i32>)

declare <16 x i32> @usub_v16i32_vv(<16 x i32>, <16 x i32>)

declare <16 x i32> @usub_v16i32_vx(<16 x i32>, i32)

declare <16 x i32> @usub_v16i32_vi(<16 x i32>)

declare <2 x i64> @usub_v2i64_vv(<2 x i64>, <2 x i64>)

declare <2 x i64> @usub_v2i64_vx(<2 x i64>, i64)

declare <2 x i64> @usub_v2i64_vi(<2 x i64>)

declare <4 x i64> @usub_v4i64_vv(<4 x i64>, <4 x i64>)

declare <4 x i64> @usub_v4i64_vx(<4 x i64>, i64)

declare <4 x i64> @usub_v4i64_vi(<4 x i64>)

declare <8 x i64> @usub_v8i64_vv(<8 x i64>, <8 x i64>)

declare <8 x i64> @usub_v8i64_vx(<8 x i64>, i64)

declare <8 x i64> @usub_v8i64_vi(<8 x i64>)

declare <16 x i64> @usub_v16i64_vv(<16 x i64>, <16 x i64>)

declare <16 x i64> @usub_v16i64_vx(<16 x i64>, i64)

declare <16 x i64> @usub_v16i64_vi(<16 x i64>)

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i16> @llvm.usub.sat.v16i16(<16 x i16>, <16 x i16>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i32> @llvm.usub.sat.v16i32(<16 x i32>, <16 x i32>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i64> @llvm.usub.sat.v16i64(<16 x i64>, <16 x i64>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i8> @llvm.usub.sat.v16i8(<16 x i8>, <16 x i8>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x i16> @llvm.usub.sat.v2i16(<2 x i16>, <2 x i16>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x i32> @llvm.usub.sat.v2i32(<2 x i32>, <2 x i32>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x i64> @llvm.usub.sat.v2i64(<2 x i64>, <2 x i64>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x i8> @llvm.usub.sat.v2i8(<2 x i8>, <2 x i8>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i16> @llvm.usub.sat.v4i16(<4 x i16>, <4 x i16>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i32> @llvm.usub.sat.v4i32(<4 x i32>, <4 x i32>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i64> @llvm.usub.sat.v4i64(<4 x i64>, <4 x i64>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i8> @llvm.usub.sat.v4i8(<4 x i8>, <4 x i8>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i16> @llvm.usub.sat.v8i16(<8 x i16>, <8 x i16>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i32> @llvm.usub.sat.v8i32(<8 x i32>, <8 x i32>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i64> @llvm.usub.sat.v8i64(<8 x i64>, <8 x i64>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i8> @llvm.usub.sat.v8i8(<8 x i8>, <8 x i8>) #0

attributes #0 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
