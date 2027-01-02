; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+f -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x i32> splat (i32 42)
@G.1 = global <8 x i8> zeroinitializer
@G.2 = global <8 x i8> splat (i8 16)
@G.3 = global float f0x7F7FFFFF
@G.4 = global i1 true
@G.5 = global <8 x i8> splat (i8 1)
@G.6 = global <8 x i8> splat (i8 127)
@G.7 = global i8 0
@G.8 = global i8 0
@G.9 = global i8 1
@G.10 = global <4 x i1> splat (i1 true)
@G.11 = global i128 170141183460469231731687303715884105727
@G.12 = global i1 false
@G.13 = global i8 -1

declare signext i8 @test_floor_si8(float)

declare signext i16 @test_floor_si16(float)

declare signext i32 @test_floor_si32(float)

declare i64 @test_floor_si64(float)

define zeroext i8 @test_floor_ui8(float %x) {
  %LGV2 = load i128, ptr @G.11, align 4
  %A4 = alloca i1, align 1
  %L = load float, ptr %A4, align 4
  %B = fadd float %x, %L
  store i1 poison, ptr %A4, align 1
  br label %BB

BB:                                               ; preds = %0
  %LGV3 = load i1, ptr @G.12, align 1
  %LGV1 = load i8, ptr @G.9, align 1
  %LGV = load i8, ptr @G.8, align 1
  %C2 = icmp ugt i8 %LGV, %LGV1
  %a = call float @llvm.floor.f32(float %x)
  %A = alloca i1, align 1
  %C4 = icmp sle i1 %C2, %LGV3
  store i1 poison, ptr %A, align 1
  %C = fcmp one float %x, +inf
  %G = getelementptr i1, ptr %A, i128 %LGV2
  store i1 %C, ptr %A, align 1
  %b = fptoui float %a to i8
  store i1 %C2, ptr %A, align 1
  %C3 = fcmp olt float %x, 1.401300e-45
  store i1 %C4, ptr %G, align 1
  store i1 %C3, ptr %A4, align 1
  store float %B, ptr %A, align 4
  ret i8 %b
}

declare zeroext i16 @test_floor_ui16(float)

declare signext i32 @test_floor_ui32(float)

declare i64 @test_floor_ui64(float)

declare signext i8 @test_ceil_si8(float)

declare signext i16 @test_ceil_si16(float)

declare signext i32 @test_ceil_si32(float)

declare i64 @test_ceil_si64(float)

declare zeroext i8 @test_ceil_ui8(float)

declare zeroext i16 @test_ceil_ui16(float)

declare signext i32 @test_ceil_ui32(float)

declare i64 @test_ceil_ui64(float)

declare signext i8 @test_trunc_si8(float)

declare signext i16 @test_trunc_si16(float)

declare signext i32 @test_trunc_si32(float)

declare i64 @test_trunc_si64(float)

declare zeroext i8 @test_trunc_ui8(float)

declare zeroext i16 @test_trunc_ui16(float)

declare signext i32 @test_trunc_ui32(float)

declare i64 @test_trunc_ui64(float)

declare signext i8 @test_round_si8(float)

declare signext i16 @test_round_si16(float)

declare signext i32 @test_round_si32(float)

declare i64 @test_round_si64(float)

declare zeroext i8 @test_round_ui8(float)

declare zeroext i16 @test_round_ui16(float)

declare signext i32 @test_round_ui32(float)

declare i64 @test_round_ui64(float)

declare signext i8 @test_roundeven_si8(float)

declare signext i16 @test_roundeven_si16(float)

declare signext i32 @test_roundeven_si32(float)

declare i64 @test_roundeven_si64(float)

declare zeroext i8 @test_roundeven_ui8(float)

declare zeroext i16 @test_roundeven_ui16(float)

declare signext i32 @test_roundeven_ui32(float)

declare i64 @test_roundeven_ui64(float)

declare float @test_floor_float(float)

define float @test_ceil_float(float %x) {
  %C2 = fcmp one float %x, %x
  %C = fcmp ole <4 x float> splat (float 1.000000e+00), splat (float 1.401300e-45)
  %A = alloca <4 x i1>, align 1
  %L1 = load i8, ptr %A, align 1
  %L2 = load <4 x float>, ptr %A, align 16
  store <4 x i1> %C, ptr %A, align 1
  %L = load i8, ptr %A, align 1
  %A1 = alloca i8, align 1
  store i8 poison, ptr %A1, align 1
  %LGV = load i8, ptr @G.7, align 1
  %B2 = sub i8 %LGV, %L1
  %a = call float @llvm.ceil.f32(float %x)
  %C4 = fcmp oge <4 x float> %L2, splat (float 1.000000e+00)
  %B = xor i8 %L, %LGV
  store <4 x i1> poison, ptr %A, align 1
  store i8 %B, ptr %A1, align 1
  store <4 x i1> %C4, ptr @G.10, align 1
  store i1 %C2, ptr @G.4, align 1
  store i8 %B2, ptr @G.13, align 1
  ret float %a
}

declare float @test_trunc_float(float)

declare float @test_round_float(float)

declare float @test_roundeven_float(float)

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.ceil.f32(float) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.floor.f32(float) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.round.f32(float) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.roundeven.f32(float) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.trunc.f32(float) #0

attributes #0 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
