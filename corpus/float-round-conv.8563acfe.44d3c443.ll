; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+f -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global float 1.000000e+00
@G.1 = global i1 true
@G.2 = global i1 true
@G.3 = global i1 false
@G.4 = global float 4.200000e+01
@G.5 = global float 1.000000e+00
@G.6 = global i16 32767
@G.7 = global <8 x i1> splat (i1 true)
@G.8 = global i16 0

declare signext i8 @test_floor_si8(float)

declare signext i16 @test_floor_si16(float)

declare signext i32 @test_floor_si32(float)

declare i64 @test_floor_si64(float)

declare zeroext i8 @test_floor_ui8(float)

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

define zeroext i8 @test_round_ui8(float %x) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV1 = load float, ptr @G.4, align 4
  %a = call float @llvm.round.f32(float %x)
  %C = fcmp une float %a, %LGV1
  %b = fptoui float %a to i8
  %B = add i16 0, 256
  store i1 %C, ptr %A, align 1
  store i16 %B, ptr @G.8, align 2
  ret i8 %b
}

declare zeroext i16 @test_round_ui16(float)

declare signext i32 @test_round_ui32(float)

declare i64 @test_round_ui64(float)

declare signext i8 @test_roundeven_si8(float)

declare signext i16 @test_roundeven_si16(float)

declare signext i32 @test_roundeven_si32(float)

declare i64 @test_roundeven_si64(float)

declare zeroext i8 @test_roundeven_ui8(float)

declare zeroext i16 @test_roundeven_ui16(float)

define signext i32 @test_roundeven_ui32(float %x) {
  %A = alloca i1, align 1
  %L4 = load <8 x i8>, ptr %A, align 8
  store i1 true, ptr %A, align 1
  %L = load i1, ptr %A, align 1
  %C5 = icmp uge <8 x i8> splat (i8 -1), %L4
  store <8 x i1> %C5, ptr @G.7, align 1
  br i1 %L, label %T, label %F

BB:                                               ; preds = %F, %T
  %LGV = load float, ptr @G, align 4
  %a = call float @llvm.roundeven.f32(float %x)
  %b = fptoui float %a to i32
  %C = fcmp false float %a, %LGV
  store i1 %C, ptr @G.1, align 1
  %E = extractelement <4 x float> splat (float 4.200000e+01), i64 -9223372036854775808
  store float %E, ptr @G.5, align 4
  ret i32 %b

T:                                                ; preds = %0
  %C1 = fcmp olt float %x, %x
  store i1 %C1, ptr %A, align 1
  br label %BB

F:                                                ; preds = %0
  br label %BB
}

declare i64 @test_roundeven_ui64(float)

declare float @test_floor_float(float)

declare float @test_ceil_float(float)

declare float @test_trunc_float(float)

declare float @test_round_float(float)

define float @test_roundeven_float(float %x) {
  %B3 = lshr i16 0, 0
  %LGV = load i1, ptr @G.2, align 1
  %B = or i1 %LGV, false
  %a = call float @llvm.roundeven.f32(float %x)
  store i1 %B, ptr @G.3, align 1
  store i16 %B3, ptr @G.6, align 2
  ret float %a
}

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
