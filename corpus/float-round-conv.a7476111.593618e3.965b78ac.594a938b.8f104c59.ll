; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+zvkb,+zfa -O3 -code-model=medium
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
@G.10 = global i16 0
@G.11 = global float 4.200000e+01
@G.12 = global i16 1
@G.13 = global i64 -9223372036854775808

declare signext i8 @test_floor_si8(float)

declare signext i16 @test_floor_si16(float)

declare signext i32 @test_floor_si32(float)

declare i64 @test_floor_si64(float)

define zeroext i8 @test_floor_ui8(float %x) {
  %a = call float @llvm.floor.f32(float %x)
  %A = alloca i1, align 1
  %L = load float, ptr %A, align 4
  %C4 = fcmp true float %x, %L
  %C3 = fcmp oeq float %x, %L
  store i1 %C3, ptr %A, align 1
  %C = fcmp one float %x, +inf
  store i1 %C, ptr %A, align 1
  %b = fptoui float %a to i8
  store i1 %C4, ptr %A, align 1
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

define zeroext i16 @test_roundeven_ui16(float %x) {
  %A4 = alloca i1, align 1
  store i1 true, ptr %A4, align 1
  %A = alloca i1, align 1
  store i1 false, ptr %A, align 1
  %LGV1 = load <8 x i8>, ptr @G.1, align 8
  %a = call float @llvm.roundeven.f32(float %x)
  %L = load i1, ptr %A, align 1
  %B3 = shl i1 true, %L
  store i1 %B3, ptr poison, align 1
  br i1 %L, label %T, label %F

BB:                                               ; preds = %T
  %LGV6 = load i64, ptr @G.13, align 4
  %C7 = icmp ule i64 %B4, %LGV6
  %B1 = and <8 x i8> %LGV1, %LGV1
  %B = mul <8 x i8> splat (i8 1), %LGV1
  %b = fptoui float %a to i16
  %B2 = fadd float %x, %a
  store <8 x i8> %B, ptr @G.2, align 8
  store <8 x i8> %B1, ptr @G.6, align 8
  store float %B2, ptr @G.3, align 4
  store i16 %b, ptr @G.12, align 2
  store i1 %C7, ptr poison, align 1
  ret i16 %b

T:                                                ; preds = %0
  %B4 = sub i64 1, 4294967296
  store i64 %B4, ptr %A, align 4
  br label %BB

F:                                                ; preds = %0
  br i1 %B3, label %T2, label %F3

BB1:                                              ; preds = %F3, %T2
  %LGV2 = load i16, ptr @G.10, align 2
  ret i16 %LGV2

T2:                                               ; preds = %F
  br label %BB1

F3:                                               ; preds = %F3, %F
  %L5 = load i1, ptr %A4, align 1
  br i1 %L5, label %BB1, label %F3
}

declare signext i32 @test_roundeven_ui32(float)

declare i64 @test_roundeven_ui64(float)

declare float @test_floor_float(float)

declare float @test_ceil_float(float)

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
