; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+f -O0 -code-model=medium
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x i32> splat (i32 42)
@G.1 = global <8 x i8> zeroinitializer
@G.2 = global <8 x i8> splat (i8 16)
@G.3 = global float f0x7F7FFFFF
@G.4 = global i1 true
@G.5 = global i128 -170141183460469231731687303715884105728
@G.6 = global i128 1
@G.7 = global ptr poison
@G.8 = global float 0.000000e+00
@G.9 = global i1 false
@G.10 = global ptr poison
@G.11 = global <4 x i1> zeroinitializer

declare signext i8 @test_floor_si8(float)

declare signext i16 @test_floor_si16(float)

define signext i32 @test_floor_si32(float %x) {
  %A = alloca float, align 4
  store float poison, ptr %A, align 4
  %LGV1 = load float, ptr @G.8, align 4
  %C3 = fcmp oge <4 x float> splat (float 4.200000e+01), splat (float f0x7F7FFFFF)
  %LGV = load float, ptr @G.3, align 4
  %a = call float @llvm.floor.f32(float %x)
  %b = fptosi float %a to i32
  %C = fcmp olt float %a, %LGV
  %C2 = fcmp one float %x, %LGV1
  %B = fmul float %LGV, 1.401300e-45
  store i1 %C, ptr @G.4, align 1
  store float %B, ptr @G.3, align 4
  store i1 %C2, ptr @G.9, align 1
  store <4 x i1> %C3, ptr @G.11, align 1
  %C4 = fcmp ule float %LGV1, +qnan
  %B6 = fmul float %x, %LGV
  store i1 %C4, ptr @G.9, align 1
  store float %B6, ptr %A, align 4
  ret i32 %b
}

declare i64 @test_floor_si64(float)

define zeroext i8 @test_floor_ui8(float %x) {
  %C = fcmp one float %x, +inf
  %a = call float @llvm.floor.f32(float %x)
  %A = alloca i1, align 1
  %G1 = getelementptr ptr, ptr %A, i1 %C
  store i1 %C, ptr %A, align 1
  %b = fptoui float %a to i8
  %G = getelementptr i1, ptr %A, i16 256
  store i1 poison, ptr %A, align 1
  store ptr %G, ptr @G.7, align 8
  store ptr %G1, ptr @G.10, align 8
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

define signext i32 @test_trunc_ui32(float %x) {
  %C = fcmp uge float f0x7F7FFFFF, %x
  %LGV = load <4 x i32>, ptr @G, align 16
  %a = call float @llvm.trunc.f32(float %x)
  %B = sub <4 x i32> %LGV, zeroinitializer
  %b = fptoui float %a to i32
  store <4 x i32> %B, ptr @G, align 16
  store i1 %C, ptr @G.4, align 1
  ret i32 %b
}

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

define zeroext i16 @test_roundeven_ui16(float %x) {
  %A = alloca i1, align 1
  store i1 false, ptr %A, align 1
  %LGV = load i1, ptr @G.4, align 1
  %LGV1 = load <8 x i8>, ptr @G.1, align 8
  %a = call float @llvm.roundeven.f32(float %x)
  %B = mul <8 x i8> splat (i8 1), %LGV1
  %b = fptoui float %a to i16
  %L = load i1, ptr %A, align 1
  br i1 %L, label %T, label %F

BB:                                               ; preds = %T
  store <8 x i8> %B, ptr @G.2, align 8
  %C = fcmp une float %x, +inf
  store i1 %C, ptr @G.4, align 1
  ret i16 %b

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %0
  ret i16 %b
}

declare signext i32 @test_roundeven_ui32(float)

declare i64 @test_roundeven_ui64(float)

declare float @test_floor_float(float)

define float @test_ceil_float(float %x) {
  %LGV = load i128, ptr @G.5, align 4
  %A = alloca <4 x i1>, align 1
  store <4 x i1> poison, ptr %A, align 1
  %a = call float @llvm.ceil.f32(float %x)
  %B = udiv i128 %LGV, 0
  %C = fcmp ole <4 x float> splat (float 1.000000e+00), splat (float 1.401300e-45)
  store <4 x i1> %C, ptr %A, align 1
  store i128 %B, ptr @G.6, align 4
  %C1 = fcmp oge float %a, %a
  store i1 %C1, ptr poison, align 1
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
