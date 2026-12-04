; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+v,+zvfhmin -O3 -code-model=small
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i16 0
@G.1 = global i64 4294967296

; Function Attrs: nounwind
declare <vscale x 1 x i8> @intrinsic_vloxei_v_nxv1i8_nxv1i8_nxv1i32(ptr, <vscale x 1 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i8> @intrinsic_vloxei_mask_v_nxv1i8_nxv1i8_nxv1i32(<vscale x 1 x i8>, ptr, <vscale x 1 x i32>, <vscale x 1 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i8> @intrinsic_vloxei_v_nxv2i8_nxv2i8_nxv2i32(ptr, <vscale x 2 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i8> @intrinsic_vloxei_mask_v_nxv2i8_nxv2i8_nxv2i32(<vscale x 2 x i8>, ptr, <vscale x 2 x i32>, <vscale x 2 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i8> @intrinsic_vloxei_v_nxv4i8_nxv4i8_nxv4i32(ptr, <vscale x 4 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i8> @intrinsic_vloxei_mask_v_nxv4i8_nxv4i8_nxv4i32(<vscale x 4 x i8>, ptr, <vscale x 4 x i32>, <vscale x 4 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i8> @intrinsic_vloxei_v_nxv8i8_nxv8i8_nxv8i32(ptr, <vscale x 8 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i8> @intrinsic_vloxei_mask_v_nxv8i8_nxv8i8_nxv8i32(<vscale x 8 x i8>, ptr, <vscale x 8 x i32>, <vscale x 8 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x i8> @intrinsic_vloxei_v_nxv16i8_nxv16i8_nxv16i32(ptr, <vscale x 16 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x i8> @intrinsic_vloxei_mask_v_nxv16i8_nxv16i8_nxv16i32(<vscale x 16 x i8>, ptr, <vscale x 16 x i32>, <vscale x 16 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i16> @intrinsic_vloxei_v_nxv1i16_nxv1i16_nxv1i32(ptr, <vscale x 1 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i16> @intrinsic_vloxei_mask_v_nxv1i16_nxv1i16_nxv1i32(<vscale x 1 x i16>, ptr, <vscale x 1 x i32>, <vscale x 1 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i16> @intrinsic_vloxei_v_nxv2i16_nxv2i16_nxv2i32(ptr, <vscale x 2 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i16> @intrinsic_vloxei_mask_v_nxv2i16_nxv2i16_nxv2i32(<vscale x 2 x i16>, ptr, <vscale x 2 x i32>, <vscale x 2 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i16> @intrinsic_vloxei_v_nxv4i16_nxv4i16_nxv4i32(ptr, <vscale x 4 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i16> @intrinsic_vloxei_mask_v_nxv4i16_nxv4i16_nxv4i32(<vscale x 4 x i16>, ptr, <vscale x 4 x i32>, <vscale x 4 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i16> @intrinsic_vloxei_v_nxv8i16_nxv8i16_nxv8i32(ptr, <vscale x 8 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i16> @intrinsic_vloxei_mask_v_nxv8i16_nxv8i16_nxv8i32(<vscale x 8 x i16>, ptr, <vscale x 8 x i32>, <vscale x 8 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x i16> @intrinsic_vloxei_v_nxv16i16_nxv16i16_nxv16i32(ptr, <vscale x 16 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x i16> @intrinsic_vloxei_mask_v_nxv16i16_nxv16i16_nxv16i32(<vscale x 16 x i16>, ptr, <vscale x 16 x i32>, <vscale x 16 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i32> @intrinsic_vloxei_v_nxv1i32_nxv1i32_nxv1i32(ptr, <vscale x 1 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i32> @intrinsic_vloxei_mask_v_nxv1i32_nxv1i32_nxv1i32(<vscale x 1 x i32>, ptr, <vscale x 1 x i32>, <vscale x 1 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i32> @intrinsic_vloxei_v_nxv2i32_nxv2i32_nxv2i32(ptr, <vscale x 2 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i32> @intrinsic_vloxei_mask_v_nxv2i32_nxv2i32_nxv2i32(<vscale x 2 x i32>, ptr, <vscale x 2 x i32>, <vscale x 2 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i32> @intrinsic_vloxei_v_nxv4i32_nxv4i32_nxv4i32(ptr, <vscale x 4 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i32> @intrinsic_vloxei_mask_v_nxv4i32_nxv4i32_nxv4i32(<vscale x 4 x i32>, ptr, <vscale x 4 x i32>, <vscale x 4 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i32> @intrinsic_vloxei_v_nxv8i32_nxv8i32_nxv8i32(ptr, <vscale x 8 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i32> @intrinsic_vloxei_mask_v_nxv8i32_nxv8i32_nxv8i32(<vscale x 8 x i32>, ptr, <vscale x 8 x i32>, <vscale x 8 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x i32> @intrinsic_vloxei_v_nxv16i32_nxv16i32_nxv16i32(ptr, <vscale x 16 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x i32> @intrinsic_vloxei_mask_v_nxv16i32_nxv16i32_nxv16i32(<vscale x 16 x i32>, ptr, <vscale x 16 x i32>, <vscale x 16 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i64> @intrinsic_vloxei_v_nxv1i64_nxv1i64_nxv1i32(ptr, <vscale x 1 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i64> @intrinsic_vloxei_mask_v_nxv1i64_nxv1i64_nxv1i32(<vscale x 1 x i64>, ptr, <vscale x 1 x i32>, <vscale x 1 x i1>, i64) #0

; Function Attrs: nounwind
define <vscale x 2 x i64> @intrinsic_vloxei_v_nxv2i64_nxv2i64_nxv2i32(ptr %0, <vscale x 2 x i32> %1, i64 %2) #0 {
entry:
  %LGV1 = load i64, ptr @G.1, align 4
  %B = urem i64 %2, %LGV1
  %a = call <vscale x 2 x i64> @llvm.riscv.vloxei.nxv2i64.p0.nxv2i32.i64(<vscale x 2 x i64> poison, ptr %0, <vscale x 2 x i32> %1, i64 %B)
  ret <vscale x 2 x i64> %a
}

; Function Attrs: nounwind
declare <vscale x 2 x i64> @intrinsic_vloxei_mask_v_nxv2i64_nxv2i64_nxv2i32(<vscale x 2 x i64>, ptr, <vscale x 2 x i32>, <vscale x 2 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i64> @intrinsic_vloxei_v_nxv4i64_nxv4i64_nxv4i32(ptr, <vscale x 4 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i64> @intrinsic_vloxei_mask_v_nxv4i64_nxv4i64_nxv4i32(<vscale x 4 x i64>, ptr, <vscale x 4 x i32>, <vscale x 4 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i64> @intrinsic_vloxei_v_nxv8i64_nxv8i64_nxv8i32(ptr, <vscale x 8 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i64> @intrinsic_vloxei_mask_v_nxv8i64_nxv8i64_nxv8i32(<vscale x 8 x i64>, ptr, <vscale x 8 x i32>, <vscale x 8 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x half> @intrinsic_vloxei_v_nxv1f16_nxv1f16_nxv1i32(ptr, <vscale x 1 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x half> @intrinsic_vloxei_mask_v_nxv1f16_nxv1f16_nxv1i32(<vscale x 1 x half>, ptr, <vscale x 1 x i32>, <vscale x 1 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x half> @intrinsic_vloxei_v_nxv2f16_nxv2f16_nxv2i32(ptr, <vscale x 2 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x half> @intrinsic_vloxei_mask_v_nxv2f16_nxv2f16_nxv2i32(<vscale x 2 x half>, ptr, <vscale x 2 x i32>, <vscale x 2 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x half> @intrinsic_vloxei_v_nxv4f16_nxv4f16_nxv4i32(ptr, <vscale x 4 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x half> @intrinsic_vloxei_mask_v_nxv4f16_nxv4f16_nxv4i32(<vscale x 4 x half>, ptr, <vscale x 4 x i32>, <vscale x 4 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x half> @intrinsic_vloxei_v_nxv8f16_nxv8f16_nxv8i32(ptr, <vscale x 8 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x half> @intrinsic_vloxei_mask_v_nxv8f16_nxv8f16_nxv8i32(<vscale x 8 x half>, ptr, <vscale x 8 x i32>, <vscale x 8 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x half> @intrinsic_vloxei_v_nxv16f16_nxv16f16_nxv16i32(ptr, <vscale x 16 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x half> @intrinsic_vloxei_mask_v_nxv16f16_nxv16f16_nxv16i32(<vscale x 16 x half>, ptr, <vscale x 16 x i32>, <vscale x 16 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x float> @intrinsic_vloxei_v_nxv1f32_nxv1f32_nxv1i32(ptr, <vscale x 1 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x float> @intrinsic_vloxei_mask_v_nxv1f32_nxv1f32_nxv1i32(<vscale x 1 x float>, ptr, <vscale x 1 x i32>, <vscale x 1 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x float> @intrinsic_vloxei_v_nxv2f32_nxv2f32_nxv2i32(ptr, <vscale x 2 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x float> @intrinsic_vloxei_mask_v_nxv2f32_nxv2f32_nxv2i32(<vscale x 2 x float>, ptr, <vscale x 2 x i32>, <vscale x 2 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x float> @intrinsic_vloxei_v_nxv4f32_nxv4f32_nxv4i32(ptr, <vscale x 4 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x float> @intrinsic_vloxei_mask_v_nxv4f32_nxv4f32_nxv4i32(<vscale x 4 x float>, ptr, <vscale x 4 x i32>, <vscale x 4 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x float> @intrinsic_vloxei_v_nxv8f32_nxv8f32_nxv8i32(ptr, <vscale x 8 x i32>, i64) #0

; Function Attrs: nounwind
define <vscale x 8 x float> @intrinsic_vloxei_mask_v_nxv8f32_nxv8f32_nxv8i32(<vscale x 8 x float> %0, ptr %1, <vscale x 8 x i32> %2, <vscale x 8 x i1> %3, i64 %4) #0 {
entry:
  %a = call <vscale x 8 x float> @llvm.riscv.vloxei.mask.nxv8f32.p0.nxv8i32.i64(<vscale x 8 x float> %0, ptr %1, <vscale x 8 x i32> %2, <vscale x 8 x i1> %3, i64 %4, i64 1)
  %C = fcmp ole <vscale x 8 x float> %a, splat (float +inf)
  store <vscale x 8 x i1> %C, ptr poison, align 1
  ret <vscale x 8 x float> %a
}

; Function Attrs: nounwind
declare <vscale x 16 x float> @intrinsic_vloxei_v_nxv16f32_nxv16f32_nxv16i32(ptr, <vscale x 16 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x float> @intrinsic_vloxei_mask_v_nxv16f32_nxv16f32_nxv16i32(<vscale x 16 x float>, ptr, <vscale x 16 x i32>, <vscale x 16 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x double> @intrinsic_vloxei_v_nxv1f64_nxv1f64_nxv1i32(ptr, <vscale x 1 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x double> @intrinsic_vloxei_mask_v_nxv1f64_nxv1f64_nxv1i32(<vscale x 1 x double>, ptr, <vscale x 1 x i32>, <vscale x 1 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x double> @intrinsic_vloxei_v_nxv2f64_nxv2f64_nxv2i32(ptr, <vscale x 2 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x double> @intrinsic_vloxei_mask_v_nxv2f64_nxv2f64_nxv2i32(<vscale x 2 x double>, ptr, <vscale x 2 x i32>, <vscale x 2 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x double> @intrinsic_vloxei_v_nxv4f64_nxv4f64_nxv4i32(ptr, <vscale x 4 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x double> @intrinsic_vloxei_mask_v_nxv4f64_nxv4f64_nxv4i32(<vscale x 4 x double>, ptr, <vscale x 4 x i32>, <vscale x 4 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x double> @intrinsic_vloxei_v_nxv8f64_nxv8f64_nxv8i32(ptr, <vscale x 8 x i32>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x double> @intrinsic_vloxei_mask_v_nxv8f64_nxv8f64_nxv8i32(<vscale x 8 x double>, ptr, <vscale x 8 x i32>, <vscale x 8 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i8> @intrinsic_vloxei_v_nxv1i8_nxv1i8_nxv1i16(ptr, <vscale x 1 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i8> @intrinsic_vloxei_mask_v_nxv1i8_nxv1i8_nxv1i16(<vscale x 1 x i8>, ptr, <vscale x 1 x i16>, <vscale x 1 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i8> @intrinsic_vloxei_v_nxv2i8_nxv2i8_nxv2i16(ptr, <vscale x 2 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i8> @intrinsic_vloxei_mask_v_nxv2i8_nxv2i8_nxv2i16(<vscale x 2 x i8>, ptr, <vscale x 2 x i16>, <vscale x 2 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i8> @intrinsic_vloxei_v_nxv4i8_nxv4i8_nxv4i16(ptr, <vscale x 4 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i8> @intrinsic_vloxei_mask_v_nxv4i8_nxv4i8_nxv4i16(<vscale x 4 x i8>, ptr, <vscale x 4 x i16>, <vscale x 4 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i8> @intrinsic_vloxei_v_nxv8i8_nxv8i8_nxv8i16(ptr, <vscale x 8 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i8> @intrinsic_vloxei_mask_v_nxv8i8_nxv8i8_nxv8i16(<vscale x 8 x i8>, ptr, <vscale x 8 x i16>, <vscale x 8 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x i8> @intrinsic_vloxei_v_nxv16i8_nxv16i8_nxv16i16(ptr, <vscale x 16 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x i8> @intrinsic_vloxei_mask_v_nxv16i8_nxv16i8_nxv16i16(<vscale x 16 x i8>, ptr, <vscale x 16 x i16>, <vscale x 16 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 32 x i8> @intrinsic_vloxei_v_nxv32i8_nxv32i8_nxv32i16(ptr, <vscale x 32 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 32 x i8> @intrinsic_vloxei_mask_v_nxv32i8_nxv32i8_nxv32i16(<vscale x 32 x i8>, ptr, <vscale x 32 x i16>, <vscale x 32 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i16> @intrinsic_vloxei_v_nxv1i16_nxv1i16_nxv1i16(ptr, <vscale x 1 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i16> @intrinsic_vloxei_mask_v_nxv1i16_nxv1i16_nxv1i16(<vscale x 1 x i16>, ptr, <vscale x 1 x i16>, <vscale x 1 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i16> @intrinsic_vloxei_v_nxv2i16_nxv2i16_nxv2i16(ptr, <vscale x 2 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i16> @intrinsic_vloxei_mask_v_nxv2i16_nxv2i16_nxv2i16(<vscale x 2 x i16>, ptr, <vscale x 2 x i16>, <vscale x 2 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i16> @intrinsic_vloxei_v_nxv4i16_nxv4i16_nxv4i16(ptr, <vscale x 4 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i16> @intrinsic_vloxei_mask_v_nxv4i16_nxv4i16_nxv4i16(<vscale x 4 x i16>, ptr, <vscale x 4 x i16>, <vscale x 4 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i16> @intrinsic_vloxei_v_nxv8i16_nxv8i16_nxv8i16(ptr, <vscale x 8 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i16> @intrinsic_vloxei_mask_v_nxv8i16_nxv8i16_nxv8i16(<vscale x 8 x i16>, ptr, <vscale x 8 x i16>, <vscale x 8 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x i16> @intrinsic_vloxei_v_nxv16i16_nxv16i16_nxv16i16(ptr, <vscale x 16 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x i16> @intrinsic_vloxei_mask_v_nxv16i16_nxv16i16_nxv16i16(<vscale x 16 x i16>, ptr, <vscale x 16 x i16>, <vscale x 16 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 32 x i16> @intrinsic_vloxei_v_nxv32i16_nxv32i16_nxv32i16(ptr, <vscale x 32 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 32 x i16> @intrinsic_vloxei_mask_v_nxv32i16_nxv32i16_nxv32i16(<vscale x 32 x i16>, ptr, <vscale x 32 x i16>, <vscale x 32 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i32> @intrinsic_vloxei_v_nxv1i32_nxv1i32_nxv1i16(ptr, <vscale x 1 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i32> @intrinsic_vloxei_mask_v_nxv1i32_nxv1i32_nxv1i16(<vscale x 1 x i32>, ptr, <vscale x 1 x i16>, <vscale x 1 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i32> @intrinsic_vloxei_v_nxv2i32_nxv2i32_nxv2i16(ptr, <vscale x 2 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i32> @intrinsic_vloxei_mask_v_nxv2i32_nxv2i32_nxv2i16(<vscale x 2 x i32>, ptr, <vscale x 2 x i16>, <vscale x 2 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i32> @intrinsic_vloxei_v_nxv4i32_nxv4i32_nxv4i16(ptr, <vscale x 4 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i32> @intrinsic_vloxei_mask_v_nxv4i32_nxv4i32_nxv4i16(<vscale x 4 x i32>, ptr, <vscale x 4 x i16>, <vscale x 4 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i32> @intrinsic_vloxei_v_nxv8i32_nxv8i32_nxv8i16(ptr, <vscale x 8 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i32> @intrinsic_vloxei_mask_v_nxv8i32_nxv8i32_nxv8i16(<vscale x 8 x i32>, ptr, <vscale x 8 x i16>, <vscale x 8 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x i32> @intrinsic_vloxei_v_nxv16i32_nxv16i32_nxv16i16(ptr, <vscale x 16 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x i32> @intrinsic_vloxei_mask_v_nxv16i32_nxv16i32_nxv16i16(<vscale x 16 x i32>, ptr, <vscale x 16 x i16>, <vscale x 16 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i64> @intrinsic_vloxei_v_nxv1i64_nxv1i64_nxv1i16(ptr, <vscale x 1 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i64> @intrinsic_vloxei_mask_v_nxv1i64_nxv1i64_nxv1i16(<vscale x 1 x i64>, ptr, <vscale x 1 x i16>, <vscale x 1 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i64> @intrinsic_vloxei_v_nxv2i64_nxv2i64_nxv2i16(ptr, <vscale x 2 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i64> @intrinsic_vloxei_mask_v_nxv2i64_nxv2i64_nxv2i16(<vscale x 2 x i64>, ptr, <vscale x 2 x i16>, <vscale x 2 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i64> @intrinsic_vloxei_v_nxv4i64_nxv4i64_nxv4i16(ptr, <vscale x 4 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i64> @intrinsic_vloxei_mask_v_nxv4i64_nxv4i64_nxv4i16(<vscale x 4 x i64>, ptr, <vscale x 4 x i16>, <vscale x 4 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i64> @intrinsic_vloxei_v_nxv8i64_nxv8i64_nxv8i16(ptr, <vscale x 8 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i64> @intrinsic_vloxei_mask_v_nxv8i64_nxv8i64_nxv8i16(<vscale x 8 x i64>, ptr, <vscale x 8 x i16>, <vscale x 8 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x half> @intrinsic_vloxei_v_nxv1f16_nxv1f16_nxv1i16(ptr, <vscale x 1 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x half> @intrinsic_vloxei_mask_v_nxv1f16_nxv1f16_nxv1i16(<vscale x 1 x half>, ptr, <vscale x 1 x i16>, <vscale x 1 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x half> @intrinsic_vloxei_v_nxv2f16_nxv2f16_nxv2i16(ptr, <vscale x 2 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x half> @intrinsic_vloxei_mask_v_nxv2f16_nxv2f16_nxv2i16(<vscale x 2 x half>, ptr, <vscale x 2 x i16>, <vscale x 2 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x half> @intrinsic_vloxei_v_nxv4f16_nxv4f16_nxv4i16(ptr, <vscale x 4 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x half> @intrinsic_vloxei_mask_v_nxv4f16_nxv4f16_nxv4i16(<vscale x 4 x half>, ptr, <vscale x 4 x i16>, <vscale x 4 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x half> @intrinsic_vloxei_v_nxv8f16_nxv8f16_nxv8i16(ptr, <vscale x 8 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x half> @intrinsic_vloxei_mask_v_nxv8f16_nxv8f16_nxv8i16(<vscale x 8 x half>, ptr, <vscale x 8 x i16>, <vscale x 8 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x half> @intrinsic_vloxei_v_nxv16f16_nxv16f16_nxv16i16(ptr, <vscale x 16 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x half> @intrinsic_vloxei_mask_v_nxv16f16_nxv16f16_nxv16i16(<vscale x 16 x half>, ptr, <vscale x 16 x i16>, <vscale x 16 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 32 x half> @intrinsic_vloxei_v_nxv32f16_nxv32f16_nxv32i16(ptr, <vscale x 32 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 32 x half> @intrinsic_vloxei_mask_v_nxv32f16_nxv32f16_nxv32i16(<vscale x 32 x half>, ptr, <vscale x 32 x i16>, <vscale x 32 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x float> @intrinsic_vloxei_v_nxv1f32_nxv1f32_nxv1i16(ptr, <vscale x 1 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x float> @intrinsic_vloxei_mask_v_nxv1f32_nxv1f32_nxv1i16(<vscale x 1 x float>, ptr, <vscale x 1 x i16>, <vscale x 1 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x float> @intrinsic_vloxei_v_nxv2f32_nxv2f32_nxv2i16(ptr, <vscale x 2 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x float> @intrinsic_vloxei_mask_v_nxv2f32_nxv2f32_nxv2i16(<vscale x 2 x float>, ptr, <vscale x 2 x i16>, <vscale x 2 x i1>, i64) #0

; Function Attrs: nounwind
define <vscale x 4 x float> @intrinsic_vloxei_v_nxv4f32_nxv4f32_nxv4i16(ptr %0, <vscale x 4 x i16> %1, i64 %2) #0 {
entry:
  %a = call <vscale x 4 x float> @llvm.riscv.vloxei.nxv4f32.p0.nxv4i16.i64(<vscale x 4 x float> poison, ptr %0, <vscale x 4 x i16> %1, i64 %2)
  %B = lshr i64 %2, 9223372036854775807
  store i64 %B, ptr poison, align 4
  ret <vscale x 4 x float> %a
}

; Function Attrs: nounwind
declare <vscale x 4 x float> @intrinsic_vloxei_mask_v_nxv4f32_nxv4f32_nxv4i16(<vscale x 4 x float>, ptr, <vscale x 4 x i16>, <vscale x 4 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x float> @intrinsic_vloxei_v_nxv8f32_nxv8f32_nxv8i16(ptr, <vscale x 8 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x float> @intrinsic_vloxei_mask_v_nxv8f32_nxv8f32_nxv8i16(<vscale x 8 x float>, ptr, <vscale x 8 x i16>, <vscale x 8 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x float> @intrinsic_vloxei_v_nxv16f32_nxv16f32_nxv16i16(ptr, <vscale x 16 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x float> @intrinsic_vloxei_mask_v_nxv16f32_nxv16f32_nxv16i16(<vscale x 16 x float>, ptr, <vscale x 16 x i16>, <vscale x 16 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x double> @intrinsic_vloxei_v_nxv1f64_nxv1f64_nxv1i16(ptr, <vscale x 1 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x double> @intrinsic_vloxei_mask_v_nxv1f64_nxv1f64_nxv1i16(<vscale x 1 x double>, ptr, <vscale x 1 x i16>, <vscale x 1 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x double> @intrinsic_vloxei_v_nxv2f64_nxv2f64_nxv2i16(ptr, <vscale x 2 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x double> @intrinsic_vloxei_mask_v_nxv2f64_nxv2f64_nxv2i16(<vscale x 2 x double>, ptr, <vscale x 2 x i16>, <vscale x 2 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x double> @intrinsic_vloxei_v_nxv4f64_nxv4f64_nxv4i16(ptr, <vscale x 4 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x double> @intrinsic_vloxei_mask_v_nxv4f64_nxv4f64_nxv4i16(<vscale x 4 x double>, ptr, <vscale x 4 x i16>, <vscale x 4 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x double> @intrinsic_vloxei_v_nxv8f64_nxv8f64_nxv8i16(ptr, <vscale x 8 x i16>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x double> @intrinsic_vloxei_mask_v_nxv8f64_nxv8f64_nxv8i16(<vscale x 8 x double>, ptr, <vscale x 8 x i16>, <vscale x 8 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i8> @intrinsic_vloxei_v_nxv1i8_nxv1i8_nxv1i8(ptr, <vscale x 1 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i8> @intrinsic_vloxei_mask_v_nxv1i8_nxv1i8_nxv1i8(<vscale x 1 x i8>, ptr, <vscale x 1 x i8>, <vscale x 1 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i8> @intrinsic_vloxei_v_nxv2i8_nxv2i8_nxv2i8(ptr, <vscale x 2 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i8> @intrinsic_vloxei_mask_v_nxv2i8_nxv2i8_nxv2i8(<vscale x 2 x i8>, ptr, <vscale x 2 x i8>, <vscale x 2 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i8> @intrinsic_vloxei_v_nxv4i8_nxv4i8_nxv4i8(ptr, <vscale x 4 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i8> @intrinsic_vloxei_mask_v_nxv4i8_nxv4i8_nxv4i8(<vscale x 4 x i8>, ptr, <vscale x 4 x i8>, <vscale x 4 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i8> @intrinsic_vloxei_v_nxv8i8_nxv8i8_nxv8i8(ptr, <vscale x 8 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i8> @intrinsic_vloxei_mask_v_nxv8i8_nxv8i8_nxv8i8(<vscale x 8 x i8>, ptr, <vscale x 8 x i8>, <vscale x 8 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x i8> @intrinsic_vloxei_v_nxv16i8_nxv16i8_nxv16i8(ptr, <vscale x 16 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x i8> @intrinsic_vloxei_mask_v_nxv16i8_nxv16i8_nxv16i8(<vscale x 16 x i8>, ptr, <vscale x 16 x i8>, <vscale x 16 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 32 x i8> @intrinsic_vloxei_v_nxv32i8_nxv32i8_nxv32i8(ptr, <vscale x 32 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 32 x i8> @intrinsic_vloxei_mask_v_nxv32i8_nxv32i8_nxv32i8(<vscale x 32 x i8>, ptr, <vscale x 32 x i8>, <vscale x 32 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 64 x i8> @intrinsic_vloxei_v_nxv64i8_nxv64i8_nxv64i8(ptr, <vscale x 64 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 64 x i8> @intrinsic_vloxei_mask_v_nxv64i8_nxv64i8_nxv64i8(<vscale x 64 x i8>, ptr, <vscale x 64 x i8>, <vscale x 64 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i16> @intrinsic_vloxei_v_nxv1i16_nxv1i16_nxv1i8(ptr, <vscale x 1 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i16> @intrinsic_vloxei_mask_v_nxv1i16_nxv1i16_nxv1i8(<vscale x 1 x i16>, ptr, <vscale x 1 x i8>, <vscale x 1 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i16> @intrinsic_vloxei_v_nxv2i16_nxv2i16_nxv2i8(ptr, <vscale x 2 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i16> @intrinsic_vloxei_mask_v_nxv2i16_nxv2i16_nxv2i8(<vscale x 2 x i16>, ptr, <vscale x 2 x i8>, <vscale x 2 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i16> @intrinsic_vloxei_v_nxv4i16_nxv4i16_nxv4i8(ptr, <vscale x 4 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i16> @intrinsic_vloxei_mask_v_nxv4i16_nxv4i16_nxv4i8(<vscale x 4 x i16>, ptr, <vscale x 4 x i8>, <vscale x 4 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i16> @intrinsic_vloxei_v_nxv8i16_nxv8i16_nxv8i8(ptr, <vscale x 8 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i16> @intrinsic_vloxei_mask_v_nxv8i16_nxv8i16_nxv8i8(<vscale x 8 x i16>, ptr, <vscale x 8 x i8>, <vscale x 8 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x i16> @intrinsic_vloxei_v_nxv16i16_nxv16i16_nxv16i8(ptr, <vscale x 16 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x i16> @intrinsic_vloxei_mask_v_nxv16i16_nxv16i16_nxv16i8(<vscale x 16 x i16>, ptr, <vscale x 16 x i8>, <vscale x 16 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 32 x i16> @intrinsic_vloxei_v_nxv32i16_nxv32i16_nxv32i8(ptr, <vscale x 32 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 32 x i16> @intrinsic_vloxei_mask_v_nxv32i16_nxv32i16_nxv32i8(<vscale x 32 x i16>, ptr, <vscale x 32 x i8>, <vscale x 32 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i32> @intrinsic_vloxei_v_nxv1i32_nxv1i32_nxv1i8(ptr, <vscale x 1 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i32> @intrinsic_vloxei_mask_v_nxv1i32_nxv1i32_nxv1i8(<vscale x 1 x i32>, ptr, <vscale x 1 x i8>, <vscale x 1 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i32> @intrinsic_vloxei_v_nxv2i32_nxv2i32_nxv2i8(ptr, <vscale x 2 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i32> @intrinsic_vloxei_mask_v_nxv2i32_nxv2i32_nxv2i8(<vscale x 2 x i32>, ptr, <vscale x 2 x i8>, <vscale x 2 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i32> @intrinsic_vloxei_v_nxv4i32_nxv4i32_nxv4i8(ptr, <vscale x 4 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i32> @intrinsic_vloxei_mask_v_nxv4i32_nxv4i32_nxv4i8(<vscale x 4 x i32>, ptr, <vscale x 4 x i8>, <vscale x 4 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i32> @intrinsic_vloxei_v_nxv8i32_nxv8i32_nxv8i8(ptr, <vscale x 8 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i32> @intrinsic_vloxei_mask_v_nxv8i32_nxv8i32_nxv8i8(<vscale x 8 x i32>, ptr, <vscale x 8 x i8>, <vscale x 8 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x i32> @intrinsic_vloxei_v_nxv16i32_nxv16i32_nxv16i8(ptr, <vscale x 16 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x i32> @intrinsic_vloxei_mask_v_nxv16i32_nxv16i32_nxv16i8(<vscale x 16 x i32>, ptr, <vscale x 16 x i8>, <vscale x 16 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i64> @intrinsic_vloxei_v_nxv1i64_nxv1i64_nxv1i8(ptr, <vscale x 1 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x i64> @intrinsic_vloxei_mask_v_nxv1i64_nxv1i64_nxv1i8(<vscale x 1 x i64>, ptr, <vscale x 1 x i8>, <vscale x 1 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i64> @intrinsic_vloxei_v_nxv2i64_nxv2i64_nxv2i8(ptr, <vscale x 2 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x i64> @intrinsic_vloxei_mask_v_nxv2i64_nxv2i64_nxv2i8(<vscale x 2 x i64>, ptr, <vscale x 2 x i8>, <vscale x 2 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i64> @intrinsic_vloxei_v_nxv4i64_nxv4i64_nxv4i8(ptr, <vscale x 4 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x i64> @intrinsic_vloxei_mask_v_nxv4i64_nxv4i64_nxv4i8(<vscale x 4 x i64>, ptr, <vscale x 4 x i8>, <vscale x 4 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i64> @intrinsic_vloxei_v_nxv8i64_nxv8i64_nxv8i8(ptr, <vscale x 8 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x i64> @intrinsic_vloxei_mask_v_nxv8i64_nxv8i64_nxv8i8(<vscale x 8 x i64>, ptr, <vscale x 8 x i8>, <vscale x 8 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x half> @intrinsic_vloxei_v_nxv1f16_nxv1f16_nxv1i8(ptr, <vscale x 1 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x half> @intrinsic_vloxei_mask_v_nxv1f16_nxv1f16_nxv1i8(<vscale x 1 x half>, ptr, <vscale x 1 x i8>, <vscale x 1 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x half> @intrinsic_vloxei_v_nxv2f16_nxv2f16_nxv2i8(ptr, <vscale x 2 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x half> @intrinsic_vloxei_mask_v_nxv2f16_nxv2f16_nxv2i8(<vscale x 2 x half>, ptr, <vscale x 2 x i8>, <vscale x 2 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x half> @intrinsic_vloxei_v_nxv4f16_nxv4f16_nxv4i8(ptr, <vscale x 4 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x half> @intrinsic_vloxei_mask_v_nxv4f16_nxv4f16_nxv4i8(<vscale x 4 x half>, ptr, <vscale x 4 x i8>, <vscale x 4 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x half> @intrinsic_vloxei_v_nxv8f16_nxv8f16_nxv8i8(ptr, <vscale x 8 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x half> @intrinsic_vloxei_mask_v_nxv8f16_nxv8f16_nxv8i8(<vscale x 8 x half>, ptr, <vscale x 8 x i8>, <vscale x 8 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x half> @intrinsic_vloxei_v_nxv16f16_nxv16f16_nxv16i8(ptr, <vscale x 16 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x half> @intrinsic_vloxei_mask_v_nxv16f16_nxv16f16_nxv16i8(<vscale x 16 x half>, ptr, <vscale x 16 x i8>, <vscale x 16 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 32 x half> @intrinsic_vloxei_v_nxv32f16_nxv32f16_nxv32i8(ptr, <vscale x 32 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 32 x half> @intrinsic_vloxei_mask_v_nxv32f16_nxv32f16_nxv32i8(<vscale x 32 x half>, ptr, <vscale x 32 x i8>, <vscale x 32 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x float> @intrinsic_vloxei_v_nxv1f32_nxv1f32_nxv1i8(ptr, <vscale x 1 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x float> @intrinsic_vloxei_mask_v_nxv1f32_nxv1f32_nxv1i8(<vscale x 1 x float>, ptr, <vscale x 1 x i8>, <vscale x 1 x i1>, i64) #0

; Function Attrs: nounwind
define <vscale x 2 x float> @intrinsic_vloxei_v_nxv2f32_nxv2f32_nxv2i8(ptr %0, <vscale x 2 x i8> %1, i64 %2) #0 {
entry:
  %A = alloca i1, align 1
  store i1 false, ptr %A, align 1
  %LGV = load i16, ptr @G, align 2
  %a = call <vscale x 2 x float> @llvm.riscv.vloxei.nxv2f32.p0.nxv2i8.i64(<vscale x 2 x float> poison, ptr %0, <vscale x 2 x i8> %1, i64 %2)
  switch i16 %LGV, label %SW_D [
    i16 29196, label %SW_C
    i16 -13405, label %SW_C1
    i16 2492, label %SW_C2
    i16 19221, label %SW_C3
    i16 -10508, label %SW_C4
    i16 -25336, label %SW_C5
  ]

BB:                                               ; preds = %SW_C5, %SW_C4, %SW_C2, %SW_C1, %SW_C
  ret <vscale x 2 x float> %a

SW_D:                                             ; preds = %entry
  ret <vscale x 2 x float> splat (float 1.401300e-45)

SW_C:                                             ; preds = %SW_C, %entry
  %L = load i1, ptr %A, align 1
  br i1 %L, label %SW_C, label %BB

SW_C1:                                            ; preds = %entry
  br label %BB

SW_C2:                                            ; preds = %entry
  br label %BB

SW_C3:                                            ; preds = %entry
  ret <vscale x 2 x float> zeroinitializer

SW_C4:                                            ; preds = %entry
  br label %BB

SW_C5:                                            ; preds = %entry
  br label %BB
}

; Function Attrs: nounwind
declare <vscale x 2 x float> @intrinsic_vloxei_mask_v_nxv2f32_nxv2f32_nxv2i8(<vscale x 2 x float>, ptr, <vscale x 2 x i8>, <vscale x 2 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x float> @intrinsic_vloxei_v_nxv4f32_nxv4f32_nxv4i8(ptr, <vscale x 4 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x float> @intrinsic_vloxei_mask_v_nxv4f32_nxv4f32_nxv4i8(<vscale x 4 x float>, ptr, <vscale x 4 x i8>, <vscale x 4 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x float> @intrinsic_vloxei_v_nxv8f32_nxv8f32_nxv8i8(ptr, <vscale x 8 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x float> @intrinsic_vloxei_mask_v_nxv8f32_nxv8f32_nxv8i8(<vscale x 8 x float>, ptr, <vscale x 8 x i8>, <vscale x 8 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x float> @intrinsic_vloxei_v_nxv16f32_nxv16f32_nxv16i8(ptr, <vscale x 16 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 16 x float> @intrinsic_vloxei_mask_v_nxv16f32_nxv16f32_nxv16i8(<vscale x 16 x float>, ptr, <vscale x 16 x i8>, <vscale x 16 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x double> @intrinsic_vloxei_v_nxv1f64_nxv1f64_nxv1i8(ptr, <vscale x 1 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 1 x double> @intrinsic_vloxei_mask_v_nxv1f64_nxv1f64_nxv1i8(<vscale x 1 x double>, ptr, <vscale x 1 x i8>, <vscale x 1 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x double> @intrinsic_vloxei_v_nxv2f64_nxv2f64_nxv2i8(ptr, <vscale x 2 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 2 x double> @intrinsic_vloxei_mask_v_nxv2f64_nxv2f64_nxv2i8(<vscale x 2 x double>, ptr, <vscale x 2 x i8>, <vscale x 2 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x double> @intrinsic_vloxei_v_nxv4f64_nxv4f64_nxv4i8(ptr, <vscale x 4 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 4 x double> @intrinsic_vloxei_mask_v_nxv4f64_nxv4f64_nxv4i8(<vscale x 4 x double>, ptr, <vscale x 4 x i8>, <vscale x 4 x i1>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x double> @intrinsic_vloxei_v_nxv8f64_nxv8f64_nxv8i8(ptr, <vscale x 8 x i8>, i64) #0

; Function Attrs: nounwind
declare <vscale x 8 x double> @intrinsic_vloxei_mask_v_nxv8f64_nxv8f64_nxv8i8(<vscale x 8 x double>, ptr, <vscale x 8 x i8>, <vscale x 8 x i1>, i64) #0

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x half> @llvm.riscv.vloxei.mask.nxv16f16.p0.nxv16i16.i64(<vscale x 16 x half>, ptr captures(none), <vscale x 16 x i16>, <vscale x 16 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x half> @llvm.riscv.vloxei.mask.nxv16f16.p0.nxv16i32.i64(<vscale x 16 x half>, ptr captures(none), <vscale x 16 x i32>, <vscale x 16 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x half> @llvm.riscv.vloxei.mask.nxv16f16.p0.nxv16i8.i64(<vscale x 16 x half>, ptr captures(none), <vscale x 16 x i8>, <vscale x 16 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x float> @llvm.riscv.vloxei.mask.nxv16f32.p0.nxv16i16.i64(<vscale x 16 x float>, ptr captures(none), <vscale x 16 x i16>, <vscale x 16 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x float> @llvm.riscv.vloxei.mask.nxv16f32.p0.nxv16i32.i64(<vscale x 16 x float>, ptr captures(none), <vscale x 16 x i32>, <vscale x 16 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x float> @llvm.riscv.vloxei.mask.nxv16f32.p0.nxv16i8.i64(<vscale x 16 x float>, ptr captures(none), <vscale x 16 x i8>, <vscale x 16 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x i16> @llvm.riscv.vloxei.mask.nxv16i16.p0.nxv16i16.i64(<vscale x 16 x i16>, ptr captures(none), <vscale x 16 x i16>, <vscale x 16 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x i16> @llvm.riscv.vloxei.mask.nxv16i16.p0.nxv16i32.i64(<vscale x 16 x i16>, ptr captures(none), <vscale x 16 x i32>, <vscale x 16 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x i16> @llvm.riscv.vloxei.mask.nxv16i16.p0.nxv16i8.i64(<vscale x 16 x i16>, ptr captures(none), <vscale x 16 x i8>, <vscale x 16 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x i32> @llvm.riscv.vloxei.mask.nxv16i32.p0.nxv16i16.i64(<vscale x 16 x i32>, ptr captures(none), <vscale x 16 x i16>, <vscale x 16 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x i32> @llvm.riscv.vloxei.mask.nxv16i32.p0.nxv16i32.i64(<vscale x 16 x i32>, ptr captures(none), <vscale x 16 x i32>, <vscale x 16 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x i32> @llvm.riscv.vloxei.mask.nxv16i32.p0.nxv16i8.i64(<vscale x 16 x i32>, ptr captures(none), <vscale x 16 x i8>, <vscale x 16 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x i8> @llvm.riscv.vloxei.mask.nxv16i8.p0.nxv16i16.i64(<vscale x 16 x i8>, ptr captures(none), <vscale x 16 x i16>, <vscale x 16 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x i8> @llvm.riscv.vloxei.mask.nxv16i8.p0.nxv16i32.i64(<vscale x 16 x i8>, ptr captures(none), <vscale x 16 x i32>, <vscale x 16 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x i8> @llvm.riscv.vloxei.mask.nxv16i8.p0.nxv16i8.i64(<vscale x 16 x i8>, ptr captures(none), <vscale x 16 x i8>, <vscale x 16 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x half> @llvm.riscv.vloxei.mask.nxv1f16.p0.nxv1i16.i64(<vscale x 1 x half>, ptr captures(none), <vscale x 1 x i16>, <vscale x 1 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x half> @llvm.riscv.vloxei.mask.nxv1f16.p0.nxv1i32.i64(<vscale x 1 x half>, ptr captures(none), <vscale x 1 x i32>, <vscale x 1 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x half> @llvm.riscv.vloxei.mask.nxv1f16.p0.nxv1i8.i64(<vscale x 1 x half>, ptr captures(none), <vscale x 1 x i8>, <vscale x 1 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x float> @llvm.riscv.vloxei.mask.nxv1f32.p0.nxv1i16.i64(<vscale x 1 x float>, ptr captures(none), <vscale x 1 x i16>, <vscale x 1 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x float> @llvm.riscv.vloxei.mask.nxv1f32.p0.nxv1i32.i64(<vscale x 1 x float>, ptr captures(none), <vscale x 1 x i32>, <vscale x 1 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x float> @llvm.riscv.vloxei.mask.nxv1f32.p0.nxv1i8.i64(<vscale x 1 x float>, ptr captures(none), <vscale x 1 x i8>, <vscale x 1 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x double> @llvm.riscv.vloxei.mask.nxv1f64.p0.nxv1i16.i64(<vscale x 1 x double>, ptr captures(none), <vscale x 1 x i16>, <vscale x 1 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x double> @llvm.riscv.vloxei.mask.nxv1f64.p0.nxv1i32.i64(<vscale x 1 x double>, ptr captures(none), <vscale x 1 x i32>, <vscale x 1 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x double> @llvm.riscv.vloxei.mask.nxv1f64.p0.nxv1i8.i64(<vscale x 1 x double>, ptr captures(none), <vscale x 1 x i8>, <vscale x 1 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i16> @llvm.riscv.vloxei.mask.nxv1i16.p0.nxv1i16.i64(<vscale x 1 x i16>, ptr captures(none), <vscale x 1 x i16>, <vscale x 1 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i16> @llvm.riscv.vloxei.mask.nxv1i16.p0.nxv1i32.i64(<vscale x 1 x i16>, ptr captures(none), <vscale x 1 x i32>, <vscale x 1 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i16> @llvm.riscv.vloxei.mask.nxv1i16.p0.nxv1i8.i64(<vscale x 1 x i16>, ptr captures(none), <vscale x 1 x i8>, <vscale x 1 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i32> @llvm.riscv.vloxei.mask.nxv1i32.p0.nxv1i16.i64(<vscale x 1 x i32>, ptr captures(none), <vscale x 1 x i16>, <vscale x 1 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i32> @llvm.riscv.vloxei.mask.nxv1i32.p0.nxv1i32.i64(<vscale x 1 x i32>, ptr captures(none), <vscale x 1 x i32>, <vscale x 1 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i32> @llvm.riscv.vloxei.mask.nxv1i32.p0.nxv1i8.i64(<vscale x 1 x i32>, ptr captures(none), <vscale x 1 x i8>, <vscale x 1 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i64> @llvm.riscv.vloxei.mask.nxv1i64.p0.nxv1i16.i64(<vscale x 1 x i64>, ptr captures(none), <vscale x 1 x i16>, <vscale x 1 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i64> @llvm.riscv.vloxei.mask.nxv1i64.p0.nxv1i32.i64(<vscale x 1 x i64>, ptr captures(none), <vscale x 1 x i32>, <vscale x 1 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i64> @llvm.riscv.vloxei.mask.nxv1i64.p0.nxv1i8.i64(<vscale x 1 x i64>, ptr captures(none), <vscale x 1 x i8>, <vscale x 1 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i8> @llvm.riscv.vloxei.mask.nxv1i8.p0.nxv1i16.i64(<vscale x 1 x i8>, ptr captures(none), <vscale x 1 x i16>, <vscale x 1 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i8> @llvm.riscv.vloxei.mask.nxv1i8.p0.nxv1i32.i64(<vscale x 1 x i8>, ptr captures(none), <vscale x 1 x i32>, <vscale x 1 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i8> @llvm.riscv.vloxei.mask.nxv1i8.p0.nxv1i8.i64(<vscale x 1 x i8>, ptr captures(none), <vscale x 1 x i8>, <vscale x 1 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x half> @llvm.riscv.vloxei.mask.nxv2f16.p0.nxv2i16.i64(<vscale x 2 x half>, ptr captures(none), <vscale x 2 x i16>, <vscale x 2 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x half> @llvm.riscv.vloxei.mask.nxv2f16.p0.nxv2i32.i64(<vscale x 2 x half>, ptr captures(none), <vscale x 2 x i32>, <vscale x 2 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x half> @llvm.riscv.vloxei.mask.nxv2f16.p0.nxv2i8.i64(<vscale x 2 x half>, ptr captures(none), <vscale x 2 x i8>, <vscale x 2 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x float> @llvm.riscv.vloxei.mask.nxv2f32.p0.nxv2i16.i64(<vscale x 2 x float>, ptr captures(none), <vscale x 2 x i16>, <vscale x 2 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x float> @llvm.riscv.vloxei.mask.nxv2f32.p0.nxv2i32.i64(<vscale x 2 x float>, ptr captures(none), <vscale x 2 x i32>, <vscale x 2 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x float> @llvm.riscv.vloxei.mask.nxv2f32.p0.nxv2i8.i64(<vscale x 2 x float>, ptr captures(none), <vscale x 2 x i8>, <vscale x 2 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x double> @llvm.riscv.vloxei.mask.nxv2f64.p0.nxv2i16.i64(<vscale x 2 x double>, ptr captures(none), <vscale x 2 x i16>, <vscale x 2 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x double> @llvm.riscv.vloxei.mask.nxv2f64.p0.nxv2i32.i64(<vscale x 2 x double>, ptr captures(none), <vscale x 2 x i32>, <vscale x 2 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x double> @llvm.riscv.vloxei.mask.nxv2f64.p0.nxv2i8.i64(<vscale x 2 x double>, ptr captures(none), <vscale x 2 x i8>, <vscale x 2 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i16> @llvm.riscv.vloxei.mask.nxv2i16.p0.nxv2i16.i64(<vscale x 2 x i16>, ptr captures(none), <vscale x 2 x i16>, <vscale x 2 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i16> @llvm.riscv.vloxei.mask.nxv2i16.p0.nxv2i32.i64(<vscale x 2 x i16>, ptr captures(none), <vscale x 2 x i32>, <vscale x 2 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i16> @llvm.riscv.vloxei.mask.nxv2i16.p0.nxv2i8.i64(<vscale x 2 x i16>, ptr captures(none), <vscale x 2 x i8>, <vscale x 2 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i32> @llvm.riscv.vloxei.mask.nxv2i32.p0.nxv2i16.i64(<vscale x 2 x i32>, ptr captures(none), <vscale x 2 x i16>, <vscale x 2 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i32> @llvm.riscv.vloxei.mask.nxv2i32.p0.nxv2i32.i64(<vscale x 2 x i32>, ptr captures(none), <vscale x 2 x i32>, <vscale x 2 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i32> @llvm.riscv.vloxei.mask.nxv2i32.p0.nxv2i8.i64(<vscale x 2 x i32>, ptr captures(none), <vscale x 2 x i8>, <vscale x 2 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i64> @llvm.riscv.vloxei.mask.nxv2i64.p0.nxv2i16.i64(<vscale x 2 x i64>, ptr captures(none), <vscale x 2 x i16>, <vscale x 2 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i64> @llvm.riscv.vloxei.mask.nxv2i64.p0.nxv2i32.i64(<vscale x 2 x i64>, ptr captures(none), <vscale x 2 x i32>, <vscale x 2 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i64> @llvm.riscv.vloxei.mask.nxv2i64.p0.nxv2i8.i64(<vscale x 2 x i64>, ptr captures(none), <vscale x 2 x i8>, <vscale x 2 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i8> @llvm.riscv.vloxei.mask.nxv2i8.p0.nxv2i16.i64(<vscale x 2 x i8>, ptr captures(none), <vscale x 2 x i16>, <vscale x 2 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i8> @llvm.riscv.vloxei.mask.nxv2i8.p0.nxv2i32.i64(<vscale x 2 x i8>, ptr captures(none), <vscale x 2 x i32>, <vscale x 2 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i8> @llvm.riscv.vloxei.mask.nxv2i8.p0.nxv2i8.i64(<vscale x 2 x i8>, ptr captures(none), <vscale x 2 x i8>, <vscale x 2 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 32 x half> @llvm.riscv.vloxei.mask.nxv32f16.p0.nxv32i16.i64(<vscale x 32 x half>, ptr captures(none), <vscale x 32 x i16>, <vscale x 32 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 32 x half> @llvm.riscv.vloxei.mask.nxv32f16.p0.nxv32i8.i64(<vscale x 32 x half>, ptr captures(none), <vscale x 32 x i8>, <vscale x 32 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 32 x i16> @llvm.riscv.vloxei.mask.nxv32i16.p0.nxv32i16.i64(<vscale x 32 x i16>, ptr captures(none), <vscale x 32 x i16>, <vscale x 32 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 32 x i16> @llvm.riscv.vloxei.mask.nxv32i16.p0.nxv32i8.i64(<vscale x 32 x i16>, ptr captures(none), <vscale x 32 x i8>, <vscale x 32 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 32 x i8> @llvm.riscv.vloxei.mask.nxv32i8.p0.nxv32i16.i64(<vscale x 32 x i8>, ptr captures(none), <vscale x 32 x i16>, <vscale x 32 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 32 x i8> @llvm.riscv.vloxei.mask.nxv32i8.p0.nxv32i8.i64(<vscale x 32 x i8>, ptr captures(none), <vscale x 32 x i8>, <vscale x 32 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x half> @llvm.riscv.vloxei.mask.nxv4f16.p0.nxv4i16.i64(<vscale x 4 x half>, ptr captures(none), <vscale x 4 x i16>, <vscale x 4 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x half> @llvm.riscv.vloxei.mask.nxv4f16.p0.nxv4i32.i64(<vscale x 4 x half>, ptr captures(none), <vscale x 4 x i32>, <vscale x 4 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x half> @llvm.riscv.vloxei.mask.nxv4f16.p0.nxv4i8.i64(<vscale x 4 x half>, ptr captures(none), <vscale x 4 x i8>, <vscale x 4 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x float> @llvm.riscv.vloxei.mask.nxv4f32.p0.nxv4i16.i64(<vscale x 4 x float>, ptr captures(none), <vscale x 4 x i16>, <vscale x 4 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x float> @llvm.riscv.vloxei.mask.nxv4f32.p0.nxv4i32.i64(<vscale x 4 x float>, ptr captures(none), <vscale x 4 x i32>, <vscale x 4 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x float> @llvm.riscv.vloxei.mask.nxv4f32.p0.nxv4i8.i64(<vscale x 4 x float>, ptr captures(none), <vscale x 4 x i8>, <vscale x 4 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x double> @llvm.riscv.vloxei.mask.nxv4f64.p0.nxv4i16.i64(<vscale x 4 x double>, ptr captures(none), <vscale x 4 x i16>, <vscale x 4 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x double> @llvm.riscv.vloxei.mask.nxv4f64.p0.nxv4i32.i64(<vscale x 4 x double>, ptr captures(none), <vscale x 4 x i32>, <vscale x 4 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x double> @llvm.riscv.vloxei.mask.nxv4f64.p0.nxv4i8.i64(<vscale x 4 x double>, ptr captures(none), <vscale x 4 x i8>, <vscale x 4 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i16> @llvm.riscv.vloxei.mask.nxv4i16.p0.nxv4i16.i64(<vscale x 4 x i16>, ptr captures(none), <vscale x 4 x i16>, <vscale x 4 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i16> @llvm.riscv.vloxei.mask.nxv4i16.p0.nxv4i32.i64(<vscale x 4 x i16>, ptr captures(none), <vscale x 4 x i32>, <vscale x 4 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i16> @llvm.riscv.vloxei.mask.nxv4i16.p0.nxv4i8.i64(<vscale x 4 x i16>, ptr captures(none), <vscale x 4 x i8>, <vscale x 4 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i32> @llvm.riscv.vloxei.mask.nxv4i32.p0.nxv4i16.i64(<vscale x 4 x i32>, ptr captures(none), <vscale x 4 x i16>, <vscale x 4 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i32> @llvm.riscv.vloxei.mask.nxv4i32.p0.nxv4i32.i64(<vscale x 4 x i32>, ptr captures(none), <vscale x 4 x i32>, <vscale x 4 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i32> @llvm.riscv.vloxei.mask.nxv4i32.p0.nxv4i8.i64(<vscale x 4 x i32>, ptr captures(none), <vscale x 4 x i8>, <vscale x 4 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i64> @llvm.riscv.vloxei.mask.nxv4i64.p0.nxv4i16.i64(<vscale x 4 x i64>, ptr captures(none), <vscale x 4 x i16>, <vscale x 4 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i64> @llvm.riscv.vloxei.mask.nxv4i64.p0.nxv4i32.i64(<vscale x 4 x i64>, ptr captures(none), <vscale x 4 x i32>, <vscale x 4 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i64> @llvm.riscv.vloxei.mask.nxv4i64.p0.nxv4i8.i64(<vscale x 4 x i64>, ptr captures(none), <vscale x 4 x i8>, <vscale x 4 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i8> @llvm.riscv.vloxei.mask.nxv4i8.p0.nxv4i16.i64(<vscale x 4 x i8>, ptr captures(none), <vscale x 4 x i16>, <vscale x 4 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i8> @llvm.riscv.vloxei.mask.nxv4i8.p0.nxv4i32.i64(<vscale x 4 x i8>, ptr captures(none), <vscale x 4 x i32>, <vscale x 4 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i8> @llvm.riscv.vloxei.mask.nxv4i8.p0.nxv4i8.i64(<vscale x 4 x i8>, ptr captures(none), <vscale x 4 x i8>, <vscale x 4 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 64 x i8> @llvm.riscv.vloxei.mask.nxv64i8.p0.nxv64i8.i64(<vscale x 64 x i8>, ptr captures(none), <vscale x 64 x i8>, <vscale x 64 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x half> @llvm.riscv.vloxei.mask.nxv8f16.p0.nxv8i16.i64(<vscale x 8 x half>, ptr captures(none), <vscale x 8 x i16>, <vscale x 8 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x half> @llvm.riscv.vloxei.mask.nxv8f16.p0.nxv8i32.i64(<vscale x 8 x half>, ptr captures(none), <vscale x 8 x i32>, <vscale x 8 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x half> @llvm.riscv.vloxei.mask.nxv8f16.p0.nxv8i8.i64(<vscale x 8 x half>, ptr captures(none), <vscale x 8 x i8>, <vscale x 8 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x float> @llvm.riscv.vloxei.mask.nxv8f32.p0.nxv8i16.i64(<vscale x 8 x float>, ptr captures(none), <vscale x 8 x i16>, <vscale x 8 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x float> @llvm.riscv.vloxei.mask.nxv8f32.p0.nxv8i32.i64(<vscale x 8 x float>, ptr captures(none), <vscale x 8 x i32>, <vscale x 8 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x float> @llvm.riscv.vloxei.mask.nxv8f32.p0.nxv8i8.i64(<vscale x 8 x float>, ptr captures(none), <vscale x 8 x i8>, <vscale x 8 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x double> @llvm.riscv.vloxei.mask.nxv8f64.p0.nxv8i16.i64(<vscale x 8 x double>, ptr captures(none), <vscale x 8 x i16>, <vscale x 8 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x double> @llvm.riscv.vloxei.mask.nxv8f64.p0.nxv8i32.i64(<vscale x 8 x double>, ptr captures(none), <vscale x 8 x i32>, <vscale x 8 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x double> @llvm.riscv.vloxei.mask.nxv8f64.p0.nxv8i8.i64(<vscale x 8 x double>, ptr captures(none), <vscale x 8 x i8>, <vscale x 8 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i16> @llvm.riscv.vloxei.mask.nxv8i16.p0.nxv8i16.i64(<vscale x 8 x i16>, ptr captures(none), <vscale x 8 x i16>, <vscale x 8 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i16> @llvm.riscv.vloxei.mask.nxv8i16.p0.nxv8i32.i64(<vscale x 8 x i16>, ptr captures(none), <vscale x 8 x i32>, <vscale x 8 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i16> @llvm.riscv.vloxei.mask.nxv8i16.p0.nxv8i8.i64(<vscale x 8 x i16>, ptr captures(none), <vscale x 8 x i8>, <vscale x 8 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i32> @llvm.riscv.vloxei.mask.nxv8i32.p0.nxv8i16.i64(<vscale x 8 x i32>, ptr captures(none), <vscale x 8 x i16>, <vscale x 8 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i32> @llvm.riscv.vloxei.mask.nxv8i32.p0.nxv8i32.i64(<vscale x 8 x i32>, ptr captures(none), <vscale x 8 x i32>, <vscale x 8 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i32> @llvm.riscv.vloxei.mask.nxv8i32.p0.nxv8i8.i64(<vscale x 8 x i32>, ptr captures(none), <vscale x 8 x i8>, <vscale x 8 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i64> @llvm.riscv.vloxei.mask.nxv8i64.p0.nxv8i16.i64(<vscale x 8 x i64>, ptr captures(none), <vscale x 8 x i16>, <vscale x 8 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i64> @llvm.riscv.vloxei.mask.nxv8i64.p0.nxv8i32.i64(<vscale x 8 x i64>, ptr captures(none), <vscale x 8 x i32>, <vscale x 8 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i64> @llvm.riscv.vloxei.mask.nxv8i64.p0.nxv8i8.i64(<vscale x 8 x i64>, ptr captures(none), <vscale x 8 x i8>, <vscale x 8 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i8> @llvm.riscv.vloxei.mask.nxv8i8.p0.nxv8i16.i64(<vscale x 8 x i8>, ptr captures(none), <vscale x 8 x i16>, <vscale x 8 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i8> @llvm.riscv.vloxei.mask.nxv8i8.p0.nxv8i32.i64(<vscale x 8 x i8>, ptr captures(none), <vscale x 8 x i32>, <vscale x 8 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i8> @llvm.riscv.vloxei.mask.nxv8i8.p0.nxv8i8.i64(<vscale x 8 x i8>, ptr captures(none), <vscale x 8 x i8>, <vscale x 8 x i1>, i64, i64 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x half> @llvm.riscv.vloxei.nxv16f16.p0.nxv16i16.i64(<vscale x 16 x half>, ptr captures(none), <vscale x 16 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x half> @llvm.riscv.vloxei.nxv16f16.p0.nxv16i32.i64(<vscale x 16 x half>, ptr captures(none), <vscale x 16 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x half> @llvm.riscv.vloxei.nxv16f16.p0.nxv16i8.i64(<vscale x 16 x half>, ptr captures(none), <vscale x 16 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x float> @llvm.riscv.vloxei.nxv16f32.p0.nxv16i16.i64(<vscale x 16 x float>, ptr captures(none), <vscale x 16 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x float> @llvm.riscv.vloxei.nxv16f32.p0.nxv16i32.i64(<vscale x 16 x float>, ptr captures(none), <vscale x 16 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x float> @llvm.riscv.vloxei.nxv16f32.p0.nxv16i8.i64(<vscale x 16 x float>, ptr captures(none), <vscale x 16 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x i16> @llvm.riscv.vloxei.nxv16i16.p0.nxv16i16.i64(<vscale x 16 x i16>, ptr captures(none), <vscale x 16 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x i16> @llvm.riscv.vloxei.nxv16i16.p0.nxv16i32.i64(<vscale x 16 x i16>, ptr captures(none), <vscale x 16 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x i16> @llvm.riscv.vloxei.nxv16i16.p0.nxv16i8.i64(<vscale x 16 x i16>, ptr captures(none), <vscale x 16 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x i32> @llvm.riscv.vloxei.nxv16i32.p0.nxv16i16.i64(<vscale x 16 x i32>, ptr captures(none), <vscale x 16 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x i32> @llvm.riscv.vloxei.nxv16i32.p0.nxv16i32.i64(<vscale x 16 x i32>, ptr captures(none), <vscale x 16 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x i32> @llvm.riscv.vloxei.nxv16i32.p0.nxv16i8.i64(<vscale x 16 x i32>, ptr captures(none), <vscale x 16 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x i8> @llvm.riscv.vloxei.nxv16i8.p0.nxv16i16.i64(<vscale x 16 x i8>, ptr captures(none), <vscale x 16 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x i8> @llvm.riscv.vloxei.nxv16i8.p0.nxv16i32.i64(<vscale x 16 x i8>, ptr captures(none), <vscale x 16 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 16 x i8> @llvm.riscv.vloxei.nxv16i8.p0.nxv16i8.i64(<vscale x 16 x i8>, ptr captures(none), <vscale x 16 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x half> @llvm.riscv.vloxei.nxv1f16.p0.nxv1i16.i64(<vscale x 1 x half>, ptr captures(none), <vscale x 1 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x half> @llvm.riscv.vloxei.nxv1f16.p0.nxv1i32.i64(<vscale x 1 x half>, ptr captures(none), <vscale x 1 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x half> @llvm.riscv.vloxei.nxv1f16.p0.nxv1i8.i64(<vscale x 1 x half>, ptr captures(none), <vscale x 1 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x float> @llvm.riscv.vloxei.nxv1f32.p0.nxv1i16.i64(<vscale x 1 x float>, ptr captures(none), <vscale x 1 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x float> @llvm.riscv.vloxei.nxv1f32.p0.nxv1i32.i64(<vscale x 1 x float>, ptr captures(none), <vscale x 1 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x float> @llvm.riscv.vloxei.nxv1f32.p0.nxv1i8.i64(<vscale x 1 x float>, ptr captures(none), <vscale x 1 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x double> @llvm.riscv.vloxei.nxv1f64.p0.nxv1i16.i64(<vscale x 1 x double>, ptr captures(none), <vscale x 1 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x double> @llvm.riscv.vloxei.nxv1f64.p0.nxv1i32.i64(<vscale x 1 x double>, ptr captures(none), <vscale x 1 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x double> @llvm.riscv.vloxei.nxv1f64.p0.nxv1i8.i64(<vscale x 1 x double>, ptr captures(none), <vscale x 1 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i16> @llvm.riscv.vloxei.nxv1i16.p0.nxv1i16.i64(<vscale x 1 x i16>, ptr captures(none), <vscale x 1 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i16> @llvm.riscv.vloxei.nxv1i16.p0.nxv1i32.i64(<vscale x 1 x i16>, ptr captures(none), <vscale x 1 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i16> @llvm.riscv.vloxei.nxv1i16.p0.nxv1i8.i64(<vscale x 1 x i16>, ptr captures(none), <vscale x 1 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i32> @llvm.riscv.vloxei.nxv1i32.p0.nxv1i16.i64(<vscale x 1 x i32>, ptr captures(none), <vscale x 1 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i32> @llvm.riscv.vloxei.nxv1i32.p0.nxv1i32.i64(<vscale x 1 x i32>, ptr captures(none), <vscale x 1 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i32> @llvm.riscv.vloxei.nxv1i32.p0.nxv1i8.i64(<vscale x 1 x i32>, ptr captures(none), <vscale x 1 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i64> @llvm.riscv.vloxei.nxv1i64.p0.nxv1i16.i64(<vscale x 1 x i64>, ptr captures(none), <vscale x 1 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i64> @llvm.riscv.vloxei.nxv1i64.p0.nxv1i32.i64(<vscale x 1 x i64>, ptr captures(none), <vscale x 1 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i64> @llvm.riscv.vloxei.nxv1i64.p0.nxv1i8.i64(<vscale x 1 x i64>, ptr captures(none), <vscale x 1 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i8> @llvm.riscv.vloxei.nxv1i8.p0.nxv1i16.i64(<vscale x 1 x i8>, ptr captures(none), <vscale x 1 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i8> @llvm.riscv.vloxei.nxv1i8.p0.nxv1i32.i64(<vscale x 1 x i8>, ptr captures(none), <vscale x 1 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 1 x i8> @llvm.riscv.vloxei.nxv1i8.p0.nxv1i8.i64(<vscale x 1 x i8>, ptr captures(none), <vscale x 1 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x half> @llvm.riscv.vloxei.nxv2f16.p0.nxv2i16.i64(<vscale x 2 x half>, ptr captures(none), <vscale x 2 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x half> @llvm.riscv.vloxei.nxv2f16.p0.nxv2i32.i64(<vscale x 2 x half>, ptr captures(none), <vscale x 2 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x half> @llvm.riscv.vloxei.nxv2f16.p0.nxv2i8.i64(<vscale x 2 x half>, ptr captures(none), <vscale x 2 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x float> @llvm.riscv.vloxei.nxv2f32.p0.nxv2i16.i64(<vscale x 2 x float>, ptr captures(none), <vscale x 2 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x float> @llvm.riscv.vloxei.nxv2f32.p0.nxv2i32.i64(<vscale x 2 x float>, ptr captures(none), <vscale x 2 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x float> @llvm.riscv.vloxei.nxv2f32.p0.nxv2i8.i64(<vscale x 2 x float>, ptr captures(none), <vscale x 2 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x double> @llvm.riscv.vloxei.nxv2f64.p0.nxv2i16.i64(<vscale x 2 x double>, ptr captures(none), <vscale x 2 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x double> @llvm.riscv.vloxei.nxv2f64.p0.nxv2i32.i64(<vscale x 2 x double>, ptr captures(none), <vscale x 2 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x double> @llvm.riscv.vloxei.nxv2f64.p0.nxv2i8.i64(<vscale x 2 x double>, ptr captures(none), <vscale x 2 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i16> @llvm.riscv.vloxei.nxv2i16.p0.nxv2i16.i64(<vscale x 2 x i16>, ptr captures(none), <vscale x 2 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i16> @llvm.riscv.vloxei.nxv2i16.p0.nxv2i32.i64(<vscale x 2 x i16>, ptr captures(none), <vscale x 2 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i16> @llvm.riscv.vloxei.nxv2i16.p0.nxv2i8.i64(<vscale x 2 x i16>, ptr captures(none), <vscale x 2 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i32> @llvm.riscv.vloxei.nxv2i32.p0.nxv2i16.i64(<vscale x 2 x i32>, ptr captures(none), <vscale x 2 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i32> @llvm.riscv.vloxei.nxv2i32.p0.nxv2i32.i64(<vscale x 2 x i32>, ptr captures(none), <vscale x 2 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i32> @llvm.riscv.vloxei.nxv2i32.p0.nxv2i8.i64(<vscale x 2 x i32>, ptr captures(none), <vscale x 2 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i64> @llvm.riscv.vloxei.nxv2i64.p0.nxv2i16.i64(<vscale x 2 x i64>, ptr captures(none), <vscale x 2 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i64> @llvm.riscv.vloxei.nxv2i64.p0.nxv2i32.i64(<vscale x 2 x i64>, ptr captures(none), <vscale x 2 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i64> @llvm.riscv.vloxei.nxv2i64.p0.nxv2i8.i64(<vscale x 2 x i64>, ptr captures(none), <vscale x 2 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i8> @llvm.riscv.vloxei.nxv2i8.p0.nxv2i16.i64(<vscale x 2 x i8>, ptr captures(none), <vscale x 2 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i8> @llvm.riscv.vloxei.nxv2i8.p0.nxv2i32.i64(<vscale x 2 x i8>, ptr captures(none), <vscale x 2 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 2 x i8> @llvm.riscv.vloxei.nxv2i8.p0.nxv2i8.i64(<vscale x 2 x i8>, ptr captures(none), <vscale x 2 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 32 x half> @llvm.riscv.vloxei.nxv32f16.p0.nxv32i16.i64(<vscale x 32 x half>, ptr captures(none), <vscale x 32 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 32 x half> @llvm.riscv.vloxei.nxv32f16.p0.nxv32i8.i64(<vscale x 32 x half>, ptr captures(none), <vscale x 32 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 32 x i16> @llvm.riscv.vloxei.nxv32i16.p0.nxv32i16.i64(<vscale x 32 x i16>, ptr captures(none), <vscale x 32 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 32 x i16> @llvm.riscv.vloxei.nxv32i16.p0.nxv32i8.i64(<vscale x 32 x i16>, ptr captures(none), <vscale x 32 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 32 x i8> @llvm.riscv.vloxei.nxv32i8.p0.nxv32i16.i64(<vscale x 32 x i8>, ptr captures(none), <vscale x 32 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 32 x i8> @llvm.riscv.vloxei.nxv32i8.p0.nxv32i8.i64(<vscale x 32 x i8>, ptr captures(none), <vscale x 32 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x half> @llvm.riscv.vloxei.nxv4f16.p0.nxv4i16.i64(<vscale x 4 x half>, ptr captures(none), <vscale x 4 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x half> @llvm.riscv.vloxei.nxv4f16.p0.nxv4i32.i64(<vscale x 4 x half>, ptr captures(none), <vscale x 4 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x half> @llvm.riscv.vloxei.nxv4f16.p0.nxv4i8.i64(<vscale x 4 x half>, ptr captures(none), <vscale x 4 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x float> @llvm.riscv.vloxei.nxv4f32.p0.nxv4i16.i64(<vscale x 4 x float>, ptr captures(none), <vscale x 4 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x float> @llvm.riscv.vloxei.nxv4f32.p0.nxv4i32.i64(<vscale x 4 x float>, ptr captures(none), <vscale x 4 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x float> @llvm.riscv.vloxei.nxv4f32.p0.nxv4i8.i64(<vscale x 4 x float>, ptr captures(none), <vscale x 4 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x double> @llvm.riscv.vloxei.nxv4f64.p0.nxv4i16.i64(<vscale x 4 x double>, ptr captures(none), <vscale x 4 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x double> @llvm.riscv.vloxei.nxv4f64.p0.nxv4i32.i64(<vscale x 4 x double>, ptr captures(none), <vscale x 4 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x double> @llvm.riscv.vloxei.nxv4f64.p0.nxv4i8.i64(<vscale x 4 x double>, ptr captures(none), <vscale x 4 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i16> @llvm.riscv.vloxei.nxv4i16.p0.nxv4i16.i64(<vscale x 4 x i16>, ptr captures(none), <vscale x 4 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i16> @llvm.riscv.vloxei.nxv4i16.p0.nxv4i32.i64(<vscale x 4 x i16>, ptr captures(none), <vscale x 4 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i16> @llvm.riscv.vloxei.nxv4i16.p0.nxv4i8.i64(<vscale x 4 x i16>, ptr captures(none), <vscale x 4 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i32> @llvm.riscv.vloxei.nxv4i32.p0.nxv4i16.i64(<vscale x 4 x i32>, ptr captures(none), <vscale x 4 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i32> @llvm.riscv.vloxei.nxv4i32.p0.nxv4i32.i64(<vscale x 4 x i32>, ptr captures(none), <vscale x 4 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i32> @llvm.riscv.vloxei.nxv4i32.p0.nxv4i8.i64(<vscale x 4 x i32>, ptr captures(none), <vscale x 4 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i64> @llvm.riscv.vloxei.nxv4i64.p0.nxv4i16.i64(<vscale x 4 x i64>, ptr captures(none), <vscale x 4 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i64> @llvm.riscv.vloxei.nxv4i64.p0.nxv4i32.i64(<vscale x 4 x i64>, ptr captures(none), <vscale x 4 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i64> @llvm.riscv.vloxei.nxv4i64.p0.nxv4i8.i64(<vscale x 4 x i64>, ptr captures(none), <vscale x 4 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i8> @llvm.riscv.vloxei.nxv4i8.p0.nxv4i16.i64(<vscale x 4 x i8>, ptr captures(none), <vscale x 4 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i8> @llvm.riscv.vloxei.nxv4i8.p0.nxv4i32.i64(<vscale x 4 x i8>, ptr captures(none), <vscale x 4 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 4 x i8> @llvm.riscv.vloxei.nxv4i8.p0.nxv4i8.i64(<vscale x 4 x i8>, ptr captures(none), <vscale x 4 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 64 x i8> @llvm.riscv.vloxei.nxv64i8.p0.nxv64i8.i64(<vscale x 64 x i8>, ptr captures(none), <vscale x 64 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x half> @llvm.riscv.vloxei.nxv8f16.p0.nxv8i16.i64(<vscale x 8 x half>, ptr captures(none), <vscale x 8 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x half> @llvm.riscv.vloxei.nxv8f16.p0.nxv8i32.i64(<vscale x 8 x half>, ptr captures(none), <vscale x 8 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x half> @llvm.riscv.vloxei.nxv8f16.p0.nxv8i8.i64(<vscale x 8 x half>, ptr captures(none), <vscale x 8 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x float> @llvm.riscv.vloxei.nxv8f32.p0.nxv8i16.i64(<vscale x 8 x float>, ptr captures(none), <vscale x 8 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x float> @llvm.riscv.vloxei.nxv8f32.p0.nxv8i32.i64(<vscale x 8 x float>, ptr captures(none), <vscale x 8 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x float> @llvm.riscv.vloxei.nxv8f32.p0.nxv8i8.i64(<vscale x 8 x float>, ptr captures(none), <vscale x 8 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x double> @llvm.riscv.vloxei.nxv8f64.p0.nxv8i16.i64(<vscale x 8 x double>, ptr captures(none), <vscale x 8 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x double> @llvm.riscv.vloxei.nxv8f64.p0.nxv8i32.i64(<vscale x 8 x double>, ptr captures(none), <vscale x 8 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x double> @llvm.riscv.vloxei.nxv8f64.p0.nxv8i8.i64(<vscale x 8 x double>, ptr captures(none), <vscale x 8 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i16> @llvm.riscv.vloxei.nxv8i16.p0.nxv8i16.i64(<vscale x 8 x i16>, ptr captures(none), <vscale x 8 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i16> @llvm.riscv.vloxei.nxv8i16.p0.nxv8i32.i64(<vscale x 8 x i16>, ptr captures(none), <vscale x 8 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i16> @llvm.riscv.vloxei.nxv8i16.p0.nxv8i8.i64(<vscale x 8 x i16>, ptr captures(none), <vscale x 8 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i32> @llvm.riscv.vloxei.nxv8i32.p0.nxv8i16.i64(<vscale x 8 x i32>, ptr captures(none), <vscale x 8 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i32> @llvm.riscv.vloxei.nxv8i32.p0.nxv8i32.i64(<vscale x 8 x i32>, ptr captures(none), <vscale x 8 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i32> @llvm.riscv.vloxei.nxv8i32.p0.nxv8i8.i64(<vscale x 8 x i32>, ptr captures(none), <vscale x 8 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i64> @llvm.riscv.vloxei.nxv8i64.p0.nxv8i16.i64(<vscale x 8 x i64>, ptr captures(none), <vscale x 8 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i64> @llvm.riscv.vloxei.nxv8i64.p0.nxv8i32.i64(<vscale x 8 x i64>, ptr captures(none), <vscale x 8 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i64> @llvm.riscv.vloxei.nxv8i64.p0.nxv8i8.i64(<vscale x 8 x i64>, ptr captures(none), <vscale x 8 x i8>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i8> @llvm.riscv.vloxei.nxv8i8.p0.nxv8i16.i64(<vscale x 8 x i8>, ptr captures(none), <vscale x 8 x i16>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i8> @llvm.riscv.vloxei.nxv8i8.p0.nxv8i32.i64(<vscale x 8 x i8>, ptr captures(none), <vscale x 8 x i32>, i64) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <vscale x 8 x i8> @llvm.riscv.vloxei.nxv8i8.p0.nxv8i8.i64(<vscale x 8 x i8>, ptr captures(none), <vscale x 8 x i8>, i64) #1

attributes #0 = { nounwind }
attributes #1 = { nocallback nofree nosync nounwind willreturn memory(read) }
