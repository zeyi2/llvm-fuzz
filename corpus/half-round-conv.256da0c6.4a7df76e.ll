; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+zfh,+zfhmin,+zvbb -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <8 x i1> splat (i1 true)
@G.1 = global i64 0
@G.2 = global i1 false
@G.3 = global half +qnan
@G.4 = global i1 true
@G.5 = global i128 18446744073709551616
@G.6 = global i16 42

define signext i8 @test_floor_si8(half %x) {
  %LGV = load i1, ptr @G.4, align 1
  %C1 = icmp sle i1 false, %LGV
  %C = icmp ugt <8 x i8> splat (i8 -128), splat (i8 16)
  %a = call half @llvm.floor.f16(half %x)
  %b = fptosi half %a to i8
  store <8 x i1> %C, ptr @G, align 1
  store i1 %C1, ptr poison, align 1
  ret i8 %b
}

declare signext i16 @test_floor_si16(half)

declare signext i32 @test_floor_si32(half)

declare i64 @test_floor_si64(half)

declare zeroext i8 @test_floor_ui8(half)

define zeroext i16 @test_floor_ui16(half %x) {
  %A11 = alloca i1, align 1
  store i1 true, ptr %A11, align 1
  %A8 = alloca i1, align 1
  store i1 false, ptr %A8, align 1
  %LGV2 = load i128, ptr @G.5, align 4
  %LGV1 = load half, ptr @G.3, align 2
  %C = fcmp oeq half %x, %LGV1
  %A = alloca i64, align 8
  store i64 poison, ptr %A, align 4
  %LGV = load i64, ptr @G.1, align 4
  %a = call half @llvm.floor.f16(half %x)
  switch i128 %LGV2, label %SW_D [
    i128 15519145504187582773, label %SW_C
    i128 3842358186714330956, label %SW_C3
    i128 8737618557456278810, label %SW_C4
    i128 9138140319512405040, label %SW_C5
    i128 9379221265173606437, label %SW_C6
    i128 14335329466052196590, label %SW_C7
  ]

BB:                                               ; preds = %SW_C6, %SW_C5, %SW_D
  %B = ashr i64 %LGV, 0
  %b = fptoui half %a to i16
  store i64 %B, ptr %A, align 4
  store i1 %C, ptr %A, align 1
  ret i16 %b

SW_D:                                             ; preds = %SW_D, %0
  %L = load i1, ptr %A8, align 1
  br i1 %L, label %SW_D, label %BB

SW_C:                                             ; preds = %0
  ret i16 32767

SW_C3:                                            ; preds = %0
  %LGV9 = load i16, ptr @G.6, align 2
  ret i16 %LGV9

SW_C4:                                            ; preds = %0
  %LGV10 = load i16, ptr @G.6, align 2
  ret i16 -1

SW_C5:                                            ; preds = %0
  br label %BB

SW_C6:                                            ; preds = %SW_C6, %0
  %L12 = load i1, ptr %A11, align 1
  br i1 %L12, label %BB, label %SW_C6

SW_C7:                                            ; preds = %0
  ret i16 0
}

declare signext i32 @test_floor_ui32(half)

declare i64 @test_floor_ui64(half)

declare signext i8 @test_ceil_si8(half)

declare signext i16 @test_ceil_si16(half)

declare signext i32 @test_ceil_si32(half)

declare i64 @test_ceil_si64(half)

declare zeroext i8 @test_ceil_ui8(half)

declare zeroext i16 @test_ceil_ui16(half)

declare signext i32 @test_ceil_ui32(half)

declare i64 @test_ceil_ui64(half)

declare signext i8 @test_trunc_si8(half)

declare signext i16 @test_trunc_si16(half)

declare signext i32 @test_trunc_si32(half)

declare i64 @test_trunc_si64(half)

declare zeroext i8 @test_trunc_ui8(half)

declare zeroext i16 @test_trunc_ui16(half)

declare signext i32 @test_trunc_ui32(half)

declare i64 @test_trunc_ui64(half)

declare signext i8 @test_round_si8(half)

declare signext i16 @test_round_si16(half)

declare signext i32 @test_round_si32(half)

declare i64 @test_round_si64(half)

declare zeroext i8 @test_round_ui8(half)

declare zeroext i16 @test_round_ui16(half)

declare signext i32 @test_round_ui32(half)

declare i64 @test_round_ui64(half)

declare signext i8 @test_roundeven_si8(half)

declare signext i16 @test_roundeven_si16(half)

declare signext i32 @test_roundeven_si32(half)

declare i64 @test_roundeven_si64(half)

declare zeroext i8 @test_roundeven_ui8(half)

declare zeroext i16 @test_roundeven_ui16(half)

declare signext i32 @test_roundeven_ui32(half)

declare i64 @test_roundeven_ui64(half)

declare half @test_floor_half(half)

declare half @test_ceil_half(half)

declare half @test_trunc_half(half)

declare half @test_round_half(half)

declare half @test_roundeven_half(half)

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare half @llvm.ceil.f16(half) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare half @llvm.floor.f16(half) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare half @llvm.round.f16(half) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare half @llvm.roundeven.f16(half) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare half @llvm.trunc.f16(half) #0

attributes #0 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
