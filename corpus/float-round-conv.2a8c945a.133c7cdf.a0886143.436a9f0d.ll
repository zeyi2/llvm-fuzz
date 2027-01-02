; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+f,+zba -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global float +qnan
@G.1 = global i1 false
@G.2 = global i1 false
@G.3 = global i16 42
@G.4 = global i128 1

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

define zeroext i8 @test_ceil_ui8(float %x) {
  %A3 = alloca i128, align 8
  store i128 poison, ptr %A3, align 4
  %A = alloca i1, align 1
  %L = load i1, ptr %A, align 1
  store i1 poison, ptr %A, align 1
  %C2 = fcmp oeq float %x, %x
  %a = call float @llvm.ceil.f32(float %x)
  %C = fcmp olt float %a, 4.200000e+01
  switch i1 %L, label %SW_D [
    i1 true, label %SW_C
    i1 false, label %SW_C3
  ]

BB:                                               ; preds = %SW_C3, %SW_C, %SW_D
  %b = fptoui float %a to i8
  store i1 %C, ptr @G.1, align 1
  %B = or i8 %b, 16
  store i1 %C2, ptr %A, align 1
  ret i8 %B

SW_D:                                             ; preds = %SW_D, %0
  %LGV = load i128, ptr @G.4, align 4
  %B2 = sub i128 -170141183460469231731687303715884105728, %LGV
  store i128 %B2, ptr %A3, align 4
  br i1 %C2, label %BB, label %SW_D

SW_C:                                             ; preds = %0
  %B1 = xor i1 %C, true
  store i1 %B1, ptr @G.2, align 1
  br label %BB

SW_C3:                                            ; preds = %0
  br label %BB
}

define zeroext i16 @test_ceil_ui16(float %x) {
  %C3 = fcmp ogt half 5.960460e-08, +qnan
  %LGV = load i16, ptr @G.3, align 2
  %C = fcmp uge float %x, %x
  %B2 = add i1 false, false
  store i1 %B2, ptr @G.1, align 1
  %B = add i32 0, -2147483648
  store i32 %B, ptr poison, align 4
  %B1 = add i16 42, %LGV
  store i1 %C, ptr poison, align 1
  store i1 %C3, ptr @G.2, align 1
  ret i16 %B1
}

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
