; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+zfh,+zfhmin,+zvbb,+zihintpause,+zfa,+zba,+zve32x -O3 -code-model=medium
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <8 x i1> splat (i1 true)
@G.1 = global i64 0
@G.2 = global i1 false
@G.3 = global i8 0
@G.4 = global i1 false
@G.5 = global i16 -1
@G.6 = global half 1.000000e+00
@G.7 = global i8 0
@G.8 = global <2 x i64> splat (i64 9223372036854775807)
@G.9 = global i64 4294967296
@G.10 = global <2 x i64> splat (i64 42)
@G.11 = global i1 false
@G.12 = global i16 -1

declare signext i8 @test_floor_si8(half)

declare signext i16 @test_floor_si16(half)

declare signext i32 @test_floor_si32(half)

declare i64 @test_floor_si64(half)

declare zeroext i8 @test_floor_ui8(half)

define zeroext i16 @test_floor_ui16(half %x) {
  %A1 = alloca i32, align 4
  store i32 -1, ptr %A1, align 4
  %A7 = alloca ptr, align 8
  %L = load i32, ptr %A7, align 4
  store ptr poison, ptr %A7, align 8
  %LGV5 = load i8, ptr @G.7, align 1
  %A4 = alloca ptr, align 8
  %L2 = load i1, ptr %A4, align 1
  store ptr poison, ptr %A4, align 8
  %LGV3 = load i16, ptr @G.5, align 2
  %L3 = load i32, ptr %A1, align 4
  switch i32 %L3, label %SW_D [
    i32 911187157, label %SW_C
    i32 1514251515, label %SW_C4
    i32 1228021669, label %SW_C5
  ]

BB:                                               ; preds = %SW_C4, %SW_C, %SW_D
  %C3 = icmp ugt i1 true, %L2
  %A = alloca i64, align 8
  store i64 poison, ptr %A, align 4
  %G = getelementptr half, ptr %A, i16 %LGV3
  %LGV = load i64, ptr @G.1, align 4
  %a = call half @llvm.floor.f16(half %x)
  %B = ashr i64 %LGV, 0
  %b = fptoui half %a to i16
  %G6 = getelementptr ptr, ptr %G, i8 %LGV5
  store i64 %B, ptr %A, align 4
  %C = icmp ult i1 %C3, %C3
  store i1 %C, ptr @G.4, align 1
  store ptr %G, ptr %A4, align 8
  store ptr %G6, ptr %A7, align 8
  ret i16 %b

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %SW_C, %0
  br i1 %L2, label %BB, label %SW_C

SW_C4:                                            ; preds = %0
  br label %BB

SW_C5:                                            ; preds = %0
  %LGV6 = load i16, ptr @G.12, align 2
  ret i16 %LGV6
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

define half @test_roundeven_half(half %x) {
  %A4 = alloca i1, align 1
  store i1 false, ptr %A4, align 1
  %LGV2 = load i1, ptr @G.11, align 1
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  br i1 %LGV2, label %T, label %F

BB:                                               ; preds = %F, %T
  %LGV6 = load i1, ptr @G.11, align 1
  %LGV1 = load <2 x i64>, ptr @G.8, align 16
  %LGV = load half, ptr @G.6, align 2
  %C3 = fcmp ole half %LGV, %x
  %C2 = fcmp ugt half %x, %LGV
  %a = call half @llvm.roundeven.f16(half %x)
  %E = extractelement <2 x i64> %LGV1, i1 %C2
  %C = fcmp uno half %a, %a
  store i1 %C, ptr poison, align 1
  store i1 %C2, ptr @G.4, align 1
  store i64 %E, ptr @G.9, align 4
  %C4 = icmp slt i64 %E, 0
  switch i1 %LGV2, label %SW_D [
    i1 true, label %SW_C
    i1 false, label %SW_C7
  ]

BB5:                                              ; preds = %SW_C7, %SW_C
  store i1 %C3, ptr @G.4, align 1
  %C1 = fcmp oeq half %x, %a
  store i1 %C4, ptr poison, align 1
  store i1 %C1, ptr %A, align 1
  ret half %a

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %F, %0
  %LGV3 = load i1, ptr @G.4, align 1
  %L = load i1, ptr %A4, align 1
  br i1 %L, label %F, label %BB

SW_D:                                             ; preds = %BB
  ret half %a

SW_C:                                             ; preds = %BB
  br label %BB5

SW_C7:                                            ; preds = %BB
  br label %BB5
}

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
