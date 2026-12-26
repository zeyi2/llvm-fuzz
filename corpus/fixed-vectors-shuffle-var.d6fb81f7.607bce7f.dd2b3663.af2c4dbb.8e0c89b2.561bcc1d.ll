; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+zvfbfmin,+zbb,+zvkb,+d,+zicsr -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <8 x i8> splat (i8 -1)
@G.1 = global bfloat 9.183550e-41
@G.2 = global i1 true
@G.3 = global double 0.000000e+00
@G.4 = global i1 false
@G.5 = global <3 x i32> splat (i32 2147483647)
@G.6 = global <4 x i24> zeroinitializer
@G.7 = global <4 x i24> zeroinitializer
@G.8 = global <4 x i24> zeroinitializer
@G.9 = global double 4.200000e+01
@G.10 = global i64 1
@G.11 = global <4 x i24> zeroinitializer
@G.12 = global i64 0

declare <8 x i8> @shuffle_v8i8(<8 x i8>, <8 x i8>)

declare <4 x i32> @shuffle_v4i32(<4 x i32>, <4 x i32>)

declare <2 x i64> @shuffle_v2i64(<2 x i64>, <2 x i64>)

declare <4 x float> @shuffle_v4f32(<4 x float>, <4 x i32>)

declare <4 x double> @shuffle_v4f64(<4 x double>, <4 x i64>)

declare <8 x half> @shuffle_v8f16(<8 x half>, <8 x i16>)

declare <8 x bfloat> @shuffle_v8bf16(<8 x bfloat>, <8 x i16>)

declare <4 x i32> @shuffle_v4i32_i8_mask(<4 x i32>, <4 x i8>)

declare <8 x i8> @shuffle_v8i8_i32_mask(<8 x i8>, <8 x i32>)

declare <8 x i1> @shuffle_v8i1(<8 x i1>, <8 x i8>)

declare <4 x i1> @shuffle_v4i1_i32_mask(<4 x i1>, <4 x i32>)

declare <1 x i64> @shuffle_v1i64(<1 x i64>, <1 x i64>)

declare <3 x i32> @shuffle_v3i32(<3 x i32>, <3 x i32>)

define <4 x i24> @shuffle_v4i24_i32_mask(<4 x i24> %v, <4 x i32> %mask) {
  %LGV2 = load i64, ptr @G.10, align 4
  %A13 = alloca i1, align 1
  store i1 false, ptr %A13, align 1
  %C = icmp ne i64 9223372036854775807, %LGV2
  %A8 = alloca i64, align 8
  store i64 9223372036854775807, ptr %A8, align 4
  %A6 = alloca <4 x i32>, align 16
  store <4 x i32> poison, ptr %A6, align 16
  %A = alloca i1, align 1
  store i1 %C, ptr %A, align 1
  %LGV1 = load <4 x i24>, ptr @G.7, align 16
  %LGV = load <4 x i24>, ptr @G.6, align 16
  %B1 = srem <4 x i24> %v, %v
  %B = add <4 x i24> %B1, %LGV
  %B2 = or <4 x i24> %B, %LGV1
  %L = load i1, ptr %A, align 1
  br i1 %L, label %T, label %F

BB:                                               ; preds = %T
  %B18 = and <4 x i32> %mask, splat (i32 2147483647)
  %LGV4 = load double, ptr @G.9, align 8
  %B5 = fsub double f0x7FEFFFFFFFFFFFFF, %LGV4
  %L9 = load i64, ptr %A8, align 4
  store <4 x i32> %B18, ptr %A13, align 16
  switch i64 %L9, label %SW_D [
    i64 6068514760542810395, label %SW_C
    i64 784181215723003350, label %SW_C10
    i64 472805790252233902, label %SW_C11
    i64 5420393593486014751, label %SW_C12
  ]

BB7:                                              ; preds = %SW_C12, %SW_C11, %SW_C, %SW_D
  store double %B5, ptr @G.9, align 8
  %B6 = shl <4 x i24> %v, splat (i24 4096)
  store <4 x i24> %B6, ptr %A13, align 16
  ret <4 x i24> %B2

T:                                                ; preds = %0
  %LGV3 = load <4 x i24>, ptr @G.8, align 16
  %B4 = xor <4 x i24> %LGV, %LGV3
  %S = shufflevector <4 x i32> zeroinitializer, <4 x i32> %mask, <4 x i32> poison
  store <4 x i24> %B4, ptr %A, align 16
  store <4 x i32> %S, ptr %A6, align 16
  br label %BB

F:                                                ; preds = %0
  %B3 = urem <4 x i24> %v, %LGV1
  %B9 = xor i1 true, true
  store <4 x i24> %B3, ptr @G.11, align 16
  store i1 %B9, ptr %A13, align 1
  ret <4 x i24> %B

SW_D:                                             ; preds = %BB
  %B8 = sub i64 4294967296, -1
  store i64 %B8, ptr @G.12, align 4
  br label %BB7

SW_C:                                             ; preds = %SW_C, %BB
  %B16 = sub <4 x i24> %LGV, %v
  %L14 = load i1, ptr %A13, align 1
  store <4 x i24> %B16, ptr poison, align 16
  %B17 = ashr <8 x i8> zeroinitializer, zeroinitializer
  store <8 x i8> %B17, ptr %A13, align 8
  br i1 %L14, label %BB7, label %SW_C

SW_C10:                                           ; preds = %BB
  ret <4 x i24> splat (i24 -8388608)

SW_C11:                                           ; preds = %BB
  br label %BB7

SW_C12:                                           ; preds = %SW_C12, %BB
  %B10 = mul <4 x i24> %LGV1, %LGV
  store <4 x i24> %B10, ptr poison, align 16
  br i1 %L, label %BB7, label %SW_C12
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
