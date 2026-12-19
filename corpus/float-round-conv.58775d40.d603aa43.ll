; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+f -O0 -code-model=small
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 false
@G.1 = global i128 42
@G.2 = global ptr poison

declare signext i8 @test_floor_si8(float)

declare signext i16 @test_floor_si16(float)

declare signext i32 @test_floor_si32(float)

declare i64 @test_floor_si64(float)

declare zeroext i8 @test_floor_ui8(float)

declare zeroext i16 @test_floor_ui16(float)

define signext i32 @test_floor_ui32(float %x) {
  %LGV = load i128, ptr @G.1, align 4
  %A1 = alloca i1, align 1
  store i1 poison, ptr %A1, align 1
  %A = alloca i16, align 2
  %L2 = load i128, ptr %A, align 4
  %L = load float, ptr %A, align 4
  store i16 poison, ptr %A, align 2
  %B3 = lshr i128 %L2, %LGV
  %a = call float @llvm.floor.f32(float %x)
  %C = fcmp one float %a, %L
  %b = fptoui float %a to i32
  %B = sdiv i16 -32768, -32768
  store i16 %B, ptr %A, align 2
  store i1 %C, ptr %A1, align 1
  store i128 %B3, ptr @G.1, align 4
  ret i32 %b
}

declare i64 @test_floor_ui64(float)

declare signext i8 @test_ceil_si8(float)

define signext i16 @test_ceil_si16(float %x) {
  %A = alloca float, align 4
  %L = load i32, ptr %A, align 4
  store float poison, ptr %A, align 4
  %a = call float @llvm.ceil.f32(float %x)
  %B = fadd float %a, 1.401300e-45
  %b = fptosi float %a to i16
  store float %B, ptr %A, align 4
  %G = getelementptr float, ptr %A, i32 %L
  store ptr %G, ptr @G.2, align 8
  ret i16 %b
}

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
