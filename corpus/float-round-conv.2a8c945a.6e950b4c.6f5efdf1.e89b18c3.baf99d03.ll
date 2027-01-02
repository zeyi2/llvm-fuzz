; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+f,+zvfh,+zbb,+zicond -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global float +qnan
@G.1 = global i1 false
@G.2 = global i1 false
@G.3 = global i1 true
@G.4 = global float +inf
@G.5 = global float +qnan
@G.6 = global i16 42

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

define zeroext i16 @test_ceil_ui16(float %x) {
  %A5 = alloca ptr, align 8
  store ptr poison, ptr %A5, align 8
  %A3 = alloca i1, align 1
  store i1 poison, ptr %A3, align 1
  %A15 = alloca i1, align 1
  store i1 false, ptr %A15, align 1
  %A13 = alloca i1, align 1
  store i1 false, ptr %A13, align 1
  %A10 = alloca i1, align 1
  store i1 true, ptr %A10, align 1
  %A = alloca i8, align 1
  store i8 42, ptr %A, align 1
  %LGV3 = load float, ptr @G.4, align 4
  %C1 = icmp eq i8 42, -1
  %L = load i8, ptr %A, align 1
  switch i8 %L, label %SW_D [
    i8 -16, label %SW_C
    i8 91, label %SW_C5
    i8 -120, label %SW_C6
    i8 84, label %SW_C7
    i8 -23, label %SW_C8
    i8 -2, label %SW_C9
  ]

BB:                                               ; preds = %SW_C9, %SW_C8, %SW_C7, %SW_C5, %SW_C, %BB1
  %a = call float @llvm.ceil.f32(float %x)
  %C = fcmp une float %a, +qnan
  %b = fptoui float %a to i16
  store i1 %C1, ptr @G.1, align 1
  store i1 %C, ptr @G.2, align 1
  %C4 = fcmp uno float %x, %x
  store i1 %C4, ptr @G.3, align 1
  %B = fdiv float %x, %LGV3
  store float %B, ptr @G.5, align 4
  ret i16 %b

SW_D:                                             ; preds = %0
  br i1 %C1, label %T, label %F

BB1:                                              ; preds = %F, %T
  %G4 = getelementptr i1, ptr %A10, i16 0
  store ptr %G4, ptr %A5, align 8
  br label %BB

SW_C:                                             ; preds = %0
  br label %BB

SW_C5:                                            ; preds = %SW_C5, %0
  %L11 = load i1, ptr %A10, align 1
  %C2 = fcmp uge float %x, +inf
  store i1 %C2, ptr %A3, align 1
  br i1 %L11, label %BB, label %SW_C5

SW_C6:                                            ; preds = %0
  %LGV12 = load i16, ptr @G.6, align 2
  ret i16 %LGV12

SW_C7:                                            ; preds = %SW_C7, %0
  %L14 = load i1, ptr %A13, align 1
  br i1 %L14, label %BB, label %SW_C7

SW_C8:                                            ; preds = %SW_C8, %0
  %G = getelementptr half, ptr %A, i128 18446744073709551616
  %L16 = load i1, ptr %A15, align 1
  store ptr %G, ptr %A15, align 8
  br i1 %L16, label %BB, label %SW_C8

SW_C9:                                            ; preds = %SW_C9, %0
  br i1 %C1, label %BB, label %SW_C9

T:                                                ; preds = %SW_D
  br label %BB1

F:                                                ; preds = %SW_D
  br label %BB1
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
