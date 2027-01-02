; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+f,+zvkb -O0 -code-model=medium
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
@G.10 = global i64 -1
@G.11 = global i1 true
@G.12 = global i1 false
@G.13 = global i1 false
@G.14 = global i16 42
@G.15 = global i16 0

declare signext i8 @test_floor_si8(float)

declare signext i16 @test_floor_si16(float)

define signext i32 @test_floor_si32(float %x) {
  %A6 = alloca i1, align 1
  store i1 poison, ptr %A6, align 1
  %A = alloca <8 x i1>, align 1
  %L1 = load float, ptr %A, align 4
  %C4 = fcmp ult float %x, %L1
  %C = icmp ult i1 %C4, true
  store <8 x i1> poison, ptr %A, align 1
  %LGV1 = load <8 x i8>, ptr @G.5, align 8
  %a = call float @llvm.floor.f32(float %x)
  %b = fptosi float %a to i32
  store i1 %C, ptr @G.4, align 1
  %C2 = icmp sle <8 x i8> splat (i8 16), %LGV1
  store <8 x i1> %C2, ptr %A, align 1
  store i1 %C4, ptr %A6, align 1
  ret i32 %b
}

declare i64 @test_floor_si64(float)

define zeroext i8 @test_floor_ui8(float %x) {
  %A4 = alloca i1, align 1
  store i1 poison, ptr %A4, align 1
  %A = alloca i1, align 1
  %L = load float, ptr %A, align 4
  %C1 = fcmp ogt float %x, +inf
  %B = fsub float %x, %x
  %C2 = fcmp ugt float %L, %B
  store i1 poison, ptr %A, align 1
  %C3 = fcmp uno float %x, %B
  %C = fcmp one float %x, +inf
  store i1 %C, ptr %A, align 1
  %b = fptoui float %B to i8
  %B1 = add i1 %C1, true
  store i1 %B1, ptr %A, align 1
  store i1 %C1, ptr @G.12, align 1
  store i1 %C2, ptr @G.13, align 1
  store i1 %C3, ptr %A4, align 1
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
  %LGV3 = load i16, ptr @G.14, align 2
  %A1 = alloca i8, align 1
  %L5 = load <4 x i1>, ptr %A1, align 1
  store i8 poison, ptr %A1, align 1
  %LGV = load i8, ptr @G.7, align 1
  %B4 = and i16 -1, %LGV3
  %A = alloca <4 x i1>, align 1
  %L1 = load i8, ptr %A, align 1
  %C2 = icmp ne i8 %LGV, %L1
  %L = load i8, ptr %A, align 1
  store <4 x i1> poison, ptr %A, align 1
  %B = xor i8 %L, %LGV
  %a = call float @llvm.ceil.f32(float %x)
  %C = fcmp ole <4 x float> splat (float 1.000000e+00), splat (float 1.401300e-45)
  store <4 x i1> %C, ptr %A, align 1
  store i8 %B, ptr %A1, align 1
  store i1 %C2, ptr @G.11, align 1
  %B6 = srem <4 x i1> %C, %L5
  store i16 %B4, ptr @G.15, align 2
  store <4 x i1> %B6, ptr poison, align 1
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
