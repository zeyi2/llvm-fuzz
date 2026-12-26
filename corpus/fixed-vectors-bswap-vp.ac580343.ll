; isel-diff-config: -mtriple=riscv32 -target-abi=ilp32d -verify-machineinstrs -mattr=+m,+zfinx -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <15 x i1> zeroinitializer
@G.1 = global <8 x i32> zeroinitializer
@G.2 = global i1 false

declare <2 x i16> @vp_bswap_v2i16(<2 x i16>, <2 x i1>, i32 zeroext)

declare <2 x i16> @vp_bswap_v2i16_unmasked(<2 x i16>, i32 zeroext)

declare <4 x i16> @vp_bswap_v4i16(<4 x i16>, <4 x i1>, i32 zeroext)

declare <4 x i16> @vp_bswap_v4i16_unmasked(<4 x i16>, i32 zeroext)

declare <8 x i16> @vp_bswap_v8i16(<8 x i16>, <8 x i1>, i32 zeroext)

declare <8 x i16> @vp_bswap_v8i16_unmasked(<8 x i16>, i32 zeroext)

declare <16 x i16> @vp_bswap_v16i16(<16 x i16>, <16 x i1>, i32 zeroext)

declare <16 x i16> @vp_bswap_v16i16_unmasked(<16 x i16>, i32 zeroext)

declare <2 x i32> @vp_bswap_v2i32(<2 x i32>, <2 x i1>, i32 zeroext)

declare <2 x i32> @vp_bswap_v2i32_unmasked(<2 x i32>, i32 zeroext)

declare <4 x i32> @vp_bswap_v4i32(<4 x i32>, <4 x i1>, i32 zeroext)

declare <4 x i32> @vp_bswap_v4i32_unmasked(<4 x i32>, i32 zeroext)

define <8 x i32> @vp_bswap_v8i32(<8 x i32> %va, <8 x i1> %m, i32 zeroext %evl) {
  %A = alloca <8 x i32>, align 32
  store <8 x i32> poison, ptr %A, align 32
  %LGV = load <8 x i32>, ptr @G.1, align 32
  %v = call <8 x i32> @llvm.bswap.v8i32(<8 x i32> %va)
  %B = xor <8 x i32> %v, %LGV
  store <8 x i32> %B, ptr %A, align 32
  ret <8 x i32> %v
}

declare <8 x i32> @vp_bswap_v8i32_unmasked(<8 x i32>, i32 zeroext)

declare <16 x i32> @vp_bswap_v16i32(<16 x i32>, <16 x i1>, i32 zeroext)

declare <16 x i32> @vp_bswap_v16i32_unmasked(<16 x i32>, i32 zeroext)

define <2 x i64> @vp_bswap_v2i64(<2 x i64> %va, <2 x i1> %m, i32 zeroext %evl) {
  %v = call <2 x i64> @llvm.bswap.v2i64(<2 x i64> %va)
  %B = sub i1 false, false
  store i1 %B, ptr @G.2, align 1
  ret <2 x i64> %v
}

declare <2 x i64> @vp_bswap_v2i64_unmasked(<2 x i64>, i32 zeroext)

declare <4 x i64> @vp_bswap_v4i64(<4 x i64>, <4 x i1>, i32 zeroext)

declare <4 x i64> @vp_bswap_v4i64_unmasked(<4 x i64>, i32 zeroext)

declare <8 x i64> @vp_bswap_v8i64(<8 x i64>, <8 x i1>, i32 zeroext)

declare <8 x i64> @vp_bswap_v8i64_unmasked(<8 x i64>, i32 zeroext)

define <15 x i64> @vp_bswap_v15i64(<15 x i64> %va, <15 x i1> %m, i32 zeroext %evl) {
  %v = call <15 x i64> @llvm.bswap.v15i64(<15 x i64> %va)
  %B = srem <15 x i1> %m, splat (i1 true)
  store <15 x i1> %B, ptr @G, align 2
  ret <15 x i64> %v
}

declare <15 x i64> @vp_bswap_v15i64_unmasked(<15 x i64>, i32 zeroext)

declare <16 x i64> @vp_bswap_v16i64(<16 x i64>, <16 x i1>, i32 zeroext)

declare <16 x i64> @vp_bswap_v16i64_unmasked(<16 x i64>, i32 zeroext)

declare <128 x i16> @vp_bswap_v128i16(<128 x i16>, <128 x i1>, i32 zeroext)

declare <128 x i16> @vp_bswap_v128i16_unmasked(<128 x i16>, i32 zeroext)

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <128 x i16> @llvm.bswap.v128i16(<128 x i16>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <15 x i64> @llvm.bswap.v15i64(<15 x i64>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i16> @llvm.bswap.v16i16(<16 x i16>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i32> @llvm.bswap.v16i32(<16 x i32>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x i64> @llvm.bswap.v16i64(<16 x i64>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x i16> @llvm.bswap.v2i16(<2 x i16>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x i32> @llvm.bswap.v2i32(<2 x i32>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x i64> @llvm.bswap.v2i64(<2 x i64>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i16> @llvm.bswap.v4i16(<4 x i16>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i32> @llvm.bswap.v4i32(<4 x i32>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i64> @llvm.bswap.v4i64(<4 x i64>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i16> @llvm.bswap.v8i16(<8 x i16>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i32> @llvm.bswap.v8i32(<8 x i32>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i64> @llvm.bswap.v8i64(<8 x i64>) #0

attributes #0 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
