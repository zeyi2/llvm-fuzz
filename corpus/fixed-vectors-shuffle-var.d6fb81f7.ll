; isel-diff-config: -mtriple=riscv64 -mattr=+zvfhmin,+zvfbfmin -O1 -code-model=small -verify-machineinstrs
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <8 x i8> splat (i8 -1)
@G.1 = global bfloat 9.183550e-41
@G.2 = global i1 true
@G.3 = global double 0.000000e+00

declare <8 x i8> @shuffle_v8i8(<8 x i8>, <8 x i8>)

declare <4 x i32> @shuffle_v4i32(<4 x i32>, <4 x i32>)

declare <2 x i64> @shuffle_v2i64(<2 x i64>, <2 x i64>)

declare <4 x float> @shuffle_v4f32(<4 x float>, <4 x i32>)

declare <4 x double> @shuffle_v4f64(<4 x double>, <4 x i64>)

define <8 x half> @shuffle_v8f16(<8 x half> %v, <8 x i16> %mask) {
  %LGV = load double, ptr @G.3, align 8
  %C = fcmp ule double +qnan, %LGV
  %res = call <8 x half> @llvm.vector.shuffle.v8f16.v8i16(<8 x half> %v, <8 x i16> %mask)
  store i1 %C, ptr poison, align 1
  ret <8 x half> %res
}

declare <8 x bfloat> @shuffle_v8bf16(<8 x bfloat>, <8 x i16>)

declare <4 x i32> @shuffle_v4i32_i8_mask(<4 x i32>, <4 x i8>)

define <8 x i8> @shuffle_v8i8_i32_mask(<8 x i8> %v, <8 x i32> %mask) {
  %A = alloca <8 x i1>, align 1
  store <8 x i1> poison, ptr %A, align 1
  %LGV = load <8 x i8>, ptr @G, align 8
  %res = call <8 x i8> @llvm.vector.shuffle.v8i8.v8i32(<8 x i8> %v, <8 x i32> %mask)
  %C = icmp sge <8 x i8> %res, %LGV
  store <8 x i1> %C, ptr %A, align 1
  ret <8 x i8> %res
}

declare <8 x i1> @shuffle_v8i1(<8 x i1>, <8 x i8>)

declare <4 x i1> @shuffle_v4i1_i32_mask(<4 x i1>, <4 x i32>)

define <1 x i64> @shuffle_v1i64(<1 x i64> %v, <1 x i64> %mask) {
  %res = call <1 x i64> @llvm.vector.shuffle.v1i64.v1i64(<1 x i64> %v, <1 x i64> %mask)
  %C = icmp ult i128 170141183460469231731687303715884105727, 170141183460469231731687303715884105727
  store i1 %C, ptr poison, align 1
  ret <1 x i64> %res
}

define <3 x i32> @shuffle_v3i32(<3 x i32> %v, <3 x i32> %mask) {
  %LGV = load bfloat, ptr @G.1, align 2
  %res = call <3 x i32> @llvm.vector.shuffle.v3i32.v3i32(<3 x i32> %v, <3 x i32> %mask)
  %C = fcmp ogt bfloat %LGV, 1.000000e+00
  store i1 %C, ptr @G.2, align 1
  ret <3 x i32> %res
}

define <4 x i24> @shuffle_v4i24_i32_mask(<4 x i24> %v, <4 x i32> %mask) {
  %B = lshr <4 x i24> %v, %v
  ret <4 x i24> %B
}

; Function Attrs: vscale_range(16,1024)
declare <512 x i8> @shuffle_v512i8(<512 x i8>, <512 x i8>) #0

; Function Attrs: vscale_range(16,1024)
declare <512 x i8> @shuffle_v512i8_i16_mask(<512 x i8>, <512 x i16>) #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <1 x i64> @llvm.vector.shuffle.v1i64.v1i64(<1 x i64>, <1 x i64>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x i64> @llvm.vector.shuffle.v2i64.v2i64(<2 x i64>, <2 x i64>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <3 x i32> @llvm.vector.shuffle.v3i32.v3i32(<3 x i32>, <3 x i32>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.vector.shuffle.v4f32.v4i32(<4 x float>, <4 x i32>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.vector.shuffle.v4f64.v4i64(<4 x double>, <4 x i64>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i1> @llvm.vector.shuffle.v4i1.v4i32(<4 x i1>, <4 x i32>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i24> @llvm.vector.shuffle.v4i24.v4i32(<4 x i24>, <4 x i32>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i32> @llvm.vector.shuffle.v4i32.v4i32(<4 x i32>, <4 x i32>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x i32> @llvm.vector.shuffle.v4i32.v4i8(<4 x i32>, <4 x i8>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <512 x i8> @llvm.vector.shuffle.v512i8.v512i16(<512 x i8>, <512 x i16>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <512 x i8> @llvm.vector.shuffle.v512i8.v512i8(<512 x i8>, <512 x i8>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x bfloat> @llvm.vector.shuffle.v8bf16.v8i16(<8 x bfloat>, <8 x i16>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x half> @llvm.vector.shuffle.v8f16.v8i16(<8 x half>, <8 x i16>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i1> @llvm.vector.shuffle.v8i1.v8i8(<8 x i1>, <8 x i8>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i8> @llvm.vector.shuffle.v8i8.v8i32(<8 x i8>, <8 x i32>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x i8> @llvm.vector.shuffle.v8i8.v8i8(<8 x i8>, <8 x i8>) #1

attributes #0 = { vscale_range(16,1024) }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
