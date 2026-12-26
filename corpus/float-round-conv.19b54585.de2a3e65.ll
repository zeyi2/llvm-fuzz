; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+zfa -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <8 x i8> splat (i8 -1)
@G.1 = global i1 false
@G.2 = global i1 false
@G.3 = global i1 false
@G.4 = global i64 1
@G.5 = global i64 9223372036854775807
@G.6 = global ptr poison

declare signext i8 @test_floor_si8(float)

declare signext i16 @test_floor_si16(float)

declare signext i32 @test_floor_si32(float)

declare i64 @test_floor_si64(float)

declare zeroext i8 @test_floor_ui8(float)

declare zeroext i16 @test_floor_ui16(float)

declare signext i32 @test_floor_ui32(float)

declare i64 @test_floor_ui64(float)

declare signext i8 @test_ceil_si8(float)

define signext i16 @test_ceil_si16(float %x) {
  %a = call float @llvm.ceil.f32(float %x)
  %B = udiv <8 x i8> splat (i8 42), splat (i8 1)
  %b = fptosi float %a to i16
  store <8 x i8> %B, ptr @G, align 8
  store i16 %b, ptr poison, align 2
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

define zeroext i8 @test_trunc_ui8(float %x) {
  %LGV = load i64, ptr @G.4, align 4
  %B = shl i64 -9223372036854775808, %LGV
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %a = call float @llvm.trunc.f32(float %x)
  %b = fptoui float %a to i8
  %C = icmp uge i16 42, 42
  store i1 %C, ptr %A, align 1
  store i64 %B, ptr @G.5, align 4
  ret i8 %b
}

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

define signext i8 @test_roundeven_si8(float %x) {
  %C2 = fcmp ult float %x, %x
  %A = alloca i1, align 1
  %L = load i128, ptr %A, align 4
  store i1 poison, ptr %A, align 1
  %G = getelementptr float, ptr %A, i128 %L
  %C = fcmp ord float %x, %x
  %a = call float @llvm.roundeven.f32(float %x)
  %b = fptosi float %a to i8
  store i1 %C, ptr @G.1, align 1
  store i1 %C2, ptr %A, align 1
  store ptr %G, ptr @G.6, align 8
  ret i8 %b
}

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
