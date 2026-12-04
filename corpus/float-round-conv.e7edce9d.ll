; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+f -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global i8 -128
@G.2 = global float 1.000000e+00
@G.3 = global i128 42

declare signext i8 @test_floor_si8(float)

declare signext i16 @test_floor_si16(float)

declare signext i32 @test_floor_si32(float)

declare i64 @test_floor_si64(float)

define zeroext i8 @test_floor_ui8(float %x) {
  %LGV = load float, ptr @G.2, align 4
  %a = call float @llvm.floor.f32(float %x)
  %b = fptoui float %a to i8
  %C = fcmp ugt float %a, %LGV
  store i1 %C, ptr @G, align 1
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

define signext i32 @test_round_si32(float %x) {
  %A = alloca i128, align 8
  store i128 poison, ptr %A, align 4
  %LGV = load i128, ptr @G.3, align 4
  %a = call float @llvm.round.f32(float %x)
  %B = shl i128 0, %LGV
  %b = fptosi float %a to i32
  store i128 %B, ptr %A, align 4
  ret i32 %b
}

declare i64 @test_round_si64(float)

define zeroext i8 @test_round_ui8(float %x) {
  %a = call float @llvm.round.f32(float %x)
  %C = fcmp one float %a, +inf
  %b = fptoui float %a to i8
  store i1 %C, ptr @G, align 1
  ret i8 %b
}

define zeroext i16 @test_round_ui16(float %x) {
  %B = and i16 -32768, -1
  %a = call float @llvm.round.f32(float %x)
  %b = fptoui float %a to i16
  store i16 %B, ptr poison, align 2
  ret i16 %b
}

declare signext i32 @test_round_ui32(float)

declare i64 @test_round_ui64(float)

declare signext i8 @test_roundeven_si8(float)

declare signext i16 @test_roundeven_si16(float)

declare signext i32 @test_roundeven_si32(float)

declare i64 @test_roundeven_si64(float)

declare zeroext i8 @test_roundeven_ui8(float)

declare zeroext i16 @test_roundeven_ui16(float)

declare signext i32 @test_roundeven_ui32(float)

define i64 @test_roundeven_ui64(float %x) {
  %B = udiv i8 0, -128
  %a = call float @llvm.roundeven.f32(float %x)
  %b = fptoui float %a to i64
  store i8 %B, ptr @G.1, align 1
  ret i64 %b
}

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
