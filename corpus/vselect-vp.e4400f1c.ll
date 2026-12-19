; isel-diff-config: -mtriple=riscv32 -target-abi=ilp32d -verify-machineinstrs -mattr=+d,+m,+zvfhmin,+v -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x i32> splat (i32 2147483647)

declare <vscale x 1 x i1> @select_nxv1i1(<vscale x 1 x i1>, <vscale x 1 x i1>, <vscale x 1 x i1>, i32 zeroext)

declare <vscale x 2 x i1> @select_nxv2i1(<vscale x 2 x i1>, <vscale x 2 x i1>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 4 x i1> @select_nxv4i1(<vscale x 4 x i1>, <vscale x 4 x i1>, <vscale x 4 x i1>, i32 zeroext)

declare <vscale x 8 x i1> @select_nxv8i1(<vscale x 8 x i1>, <vscale x 8 x i1>, <vscale x 8 x i1>, i32 zeroext)

declare <vscale x 16 x i1> @select_nxv16i1(<vscale x 16 x i1>, <vscale x 16 x i1>, <vscale x 16 x i1>, i32 zeroext)

declare <vscale x 32 x i1> @select_nxv32i1(<vscale x 32 x i1>, <vscale x 32 x i1>, <vscale x 32 x i1>, i32 zeroext)

declare <vscale x 64 x i1> @select_nxv64i1(<vscale x 64 x i1>, <vscale x 64 x i1>, <vscale x 64 x i1>, i32 zeroext)

declare <vscale x 8 x i7> @select_nxv8i7(<vscale x 8 x i1>, <vscale x 8 x i7>, <vscale x 8 x i7>, i32 zeroext)

declare <vscale x 1 x i8> @select_nxv1i8(<vscale x 1 x i1>, <vscale x 1 x i8>, <vscale x 1 x i8>, i32 zeroext)

declare <vscale x 2 x i8> @select_nxv2i8(<vscale x 2 x i1>, <vscale x 2 x i8>, <vscale x 2 x i8>, i32 zeroext)

declare <vscale x 4 x i8> @select_nxv4i8(<vscale x 4 x i1>, <vscale x 4 x i8>, <vscale x 4 x i8>, i32 zeroext)

declare <vscale x 8 x i8> @select_nxv8i8(<vscale x 8 x i1>, <vscale x 8 x i8>, <vscale x 8 x i8>, i32 zeroext)

declare <vscale x 14 x i8> @select_nxv14i8(<vscale x 14 x i1>, <vscale x 14 x i8>, <vscale x 14 x i8>, i32 zeroext)

declare <vscale x 16 x i8> @select_nxv16i8(<vscale x 16 x i1>, <vscale x 16 x i8>, <vscale x 16 x i8>, i32 zeroext)

declare <vscale x 32 x i8> @select_nxv32i8(<vscale x 32 x i1>, <vscale x 32 x i8>, <vscale x 32 x i8>, i32 zeroext)

declare <vscale x 64 x i8> @select_nxv64i8(<vscale x 64 x i1>, <vscale x 64 x i8>, <vscale x 64 x i8>, i32 zeroext)

declare <vscale x 1 x i16> @select_nxv1i16(<vscale x 1 x i1>, <vscale x 1 x i16>, <vscale x 1 x i16>, i32 zeroext)

declare <vscale x 2 x i16> @select_nxv2i16(<vscale x 2 x i1>, <vscale x 2 x i16>, <vscale x 2 x i16>, i32 zeroext)

declare <vscale x 4 x i16> @select_nxv4i16(<vscale x 4 x i1>, <vscale x 4 x i16>, <vscale x 4 x i16>, i32 zeroext)

declare <vscale x 8 x i16> @select_nxv8i16(<vscale x 8 x i1>, <vscale x 8 x i16>, <vscale x 8 x i16>, i32 zeroext)

declare <vscale x 16 x i16> @select_nxv16i16(<vscale x 16 x i1>, <vscale x 16 x i16>, <vscale x 16 x i16>, i32 zeroext)

declare <vscale x 32 x i16> @select_nxv32i16(<vscale x 32 x i1>, <vscale x 32 x i16>, <vscale x 32 x i16>, i32 zeroext)

declare <vscale x 1 x i32> @select_nxv1i32(<vscale x 1 x i1>, <vscale x 1 x i32>, <vscale x 1 x i32>, i32 zeroext)

declare <vscale x 2 x i32> @select_nxv2i32(<vscale x 2 x i1>, <vscale x 2 x i32>, <vscale x 2 x i32>, i32 zeroext)

declare <vscale x 4 x i32> @select_nxv4i32(<vscale x 4 x i1>, <vscale x 4 x i32>, <vscale x 4 x i32>, i32 zeroext)

declare <vscale x 8 x i32> @select_nxv8i32(<vscale x 8 x i1>, <vscale x 8 x i32>, <vscale x 8 x i32>, i32 zeroext)

declare <vscale x 16 x i32> @select_nxv16i32(<vscale x 16 x i1>, <vscale x 16 x i32>, <vscale x 16 x i32>, i32 zeroext)

define <vscale x 32 x i32> @select_nxv32i32(<vscale x 32 x i1> %a, <vscale x 32 x i32> %b, <vscale x 32 x i32> %c, i32 zeroext %evl) {
  %LGV = load <4 x i32>, ptr @G, align 16
  %v = select <vscale x 32 x i1> %a, <vscale x 32 x i32> %b, <vscale x 32 x i32> %c
  %I = insertelement <4 x i32> %LGV, i32 %evl, i32 2147483647
  store <4 x i32> %I, ptr poison, align 16
  ret <vscale x 32 x i32> %v
}

declare <vscale x 32 x i32> @select_evl_nxv32i32(<vscale x 32 x i1>, <vscale x 32 x i32>, <vscale x 32 x i32>)

declare <vscale x 1 x i64> @select_nxv1i64(<vscale x 1 x i1>, <vscale x 1 x i64>, <vscale x 1 x i64>, i32 zeroext)

declare <vscale x 2 x i64> @select_nxv2i64(<vscale x 2 x i1>, <vscale x 2 x i64>, <vscale x 2 x i64>, i32 zeroext)

declare <vscale x 2 x i64> @select_nxv2i64_constant_true(<vscale x 2 x i1>, <vscale x 2 x i64>, i32 zeroext)

declare <vscale x 2 x i64> @select_nxv2i64_constant_false(<vscale x 2 x i1>, <vscale x 2 x i64>, i32 zeroext)

declare <vscale x 4 x i64> @select_nxv4i64(<vscale x 4 x i1>, <vscale x 4 x i64>, <vscale x 4 x i64>, i32 zeroext)

declare <vscale x 8 x i64> @select_nxv8i64(<vscale x 8 x i1>, <vscale x 8 x i64>, <vscale x 8 x i64>, i32 zeroext)

declare <vscale x 1 x half> @select_nxv1f16(<vscale x 1 x i1>, <vscale x 1 x half>, <vscale x 1 x half>, i32 zeroext)

declare <vscale x 2 x half> @select_nxv2f16(<vscale x 2 x i1>, <vscale x 2 x half>, <vscale x 2 x half>, i32 zeroext)

declare <vscale x 4 x half> @select_nxv4f16(<vscale x 4 x i1>, <vscale x 4 x half>, <vscale x 4 x half>, i32 zeroext)

declare <vscale x 8 x half> @select_nxv8f16(<vscale x 8 x i1>, <vscale x 8 x half>, <vscale x 8 x half>, i32 zeroext)

declare <vscale x 16 x half> @select_nxv16f16(<vscale x 16 x i1>, <vscale x 16 x half>, <vscale x 16 x half>, i32 zeroext)

declare <vscale x 32 x half> @select_nxv32f16(<vscale x 32 x i1>, <vscale x 32 x half>, <vscale x 32 x half>, i32 zeroext)

declare <vscale x 1 x float> @select_nxv1f32(<vscale x 1 x i1>, <vscale x 1 x float>, <vscale x 1 x float>, i32 zeroext)

declare <vscale x 2 x float> @select_nxv2f32(<vscale x 2 x i1>, <vscale x 2 x float>, <vscale x 2 x float>, i32 zeroext)

declare <vscale x 4 x float> @select_nxv4f32(<vscale x 4 x i1>, <vscale x 4 x float>, <vscale x 4 x float>, i32 zeroext)

declare <vscale x 8 x float> @select_nxv8f32(<vscale x 8 x i1>, <vscale x 8 x float>, <vscale x 8 x float>, i32 zeroext)

declare <vscale x 16 x float> @select_nxv16f32(<vscale x 16 x i1>, <vscale x 16 x float>, <vscale x 16 x float>, i32 zeroext)

declare <vscale x 1 x double> @select_nxv1f64(<vscale x 1 x i1>, <vscale x 1 x double>, <vscale x 1 x double>, i32 zeroext)

declare <vscale x 2 x double> @select_nxv2f64(<vscale x 2 x i1>, <vscale x 2 x double>, <vscale x 2 x double>, i32 zeroext)

declare <vscale x 4 x double> @select_nxv4f64(<vscale x 4 x i1>, <vscale x 4 x double>, <vscale x 4 x double>, i32 zeroext)

define <vscale x 8 x double> @select_nxv8f64(<vscale x 8 x i1> %a, <vscale x 8 x double> %b, <vscale x 8 x double> %c, i32 zeroext %evl) {
  %v = select <vscale x 8 x i1> %a, <vscale x 8 x double> %b, <vscale x 8 x double> %c
  store <vscale x 8 x double> %v, ptr poison, align 64
  ret <vscale x 8 x double> %v
}

declare <vscale x 16 x double> @select_nxv16f64(<vscale x 16 x i1>, <vscale x 16 x double>, <vscale x 16 x double>, i32 zeroext)

declare <vscale x 2 x i1> @select_zero(<vscale x 2 x i1>, <vscale x 2 x i1>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i1> @select_one(<vscale x 2 x i1>, <vscale x 2 x i1>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i1> @select_x_zero(<vscale x 2 x i1>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i1> @select_x_one(<vscale x 2 x i1>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i1> @select_zero_x(<vscale x 2 x i1>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i1> @select_one_x(<vscale x 2 x i1>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i1> @select_cond_cond_x(<vscale x 2 x i1>, <vscale x 2 x i1>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i1> @select_cond_x_cond(<vscale x 2 x i1>, <vscale x 2 x i1>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i1> @select_undef_T_F(<vscale x 2 x i1>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i1> @select_undef_undef_F(<vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i1> @select_unknown_undef_F(<vscale x 2 x i1>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i1> @select_unknown_T_undef(<vscale x 2 x i1>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i1> @select_false_T_F(<vscale x 2 x i1>, <vscale x 2 x i1>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i1> @select_unknown_T_T(<vscale x 2 x i1>, <vscale x 2 x i1>, i32 zeroext)

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vscale.i32() #0

attributes #0 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
