; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+zfh,+zfhmin,+zvbb,+zihintpause,+zfa -O3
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
@G.11 = global i1 true
@G.12 = global bfloat +qnan
@G.13 = global i1 false

declare signext i8 @test_floor_si8(half)

declare signext i16 @test_floor_si16(half)

declare signext i32 @test_floor_si32(half)

declare i64 @test_floor_si64(half)

declare zeroext i8 @test_floor_ui8(half)

define zeroext i16 @test_floor_ui16(half %x) {
  %a = call half @llvm.floor.f16(half %x)
  %LGV3 = load i16, ptr @G.5, align 2
  %A6 = alloca i1, align 1
  %LGV5 = load i8, ptr @G.7, align 1
  %C = fcmp une half %x, %x
  %LGV = load i64, ptr @G.1, align 4
  %B = ashr i64 %LGV, 0
  %C4 = fcmp ord half %x, %x
  %A4 = alloca ptr, align 8
  store i1 %C4, ptr @G.4, align 1
  %C2 = fcmp ule half %x, %x
  store ptr poison, ptr %A4, align 8
  %b = fptoui half %a to i16
  %A7 = alloca ptr, align 8
  %L = load i8, ptr %A6, align 1
  %A = alloca i64, align 8
  %C3 = icmp sle i64 -9223372036854775808, %B
  store i1 poison, ptr %A6, align 1
  %C5 = fcmp uno half %x, %x
  store i64 %B, ptr %A, align 4
  %G = getelementptr half, ptr %A, i16 %LGV3
  %G6 = getelementptr ptr, ptr %G, i8 %LGV5
  store i64 poison, ptr %A, align 4
  store i1 %C2, ptr %G6, align 1
  store i1 %C3, ptr %G6, align 1
  %L5 = load i128, ptr %A, align 4
  store ptr %G6, ptr %A7, align 8
  %C8 = icmp sgt i8 %L, %LGV5
  store ptr %G, ptr %A4, align 8
  store ptr poison, ptr %A7, align 8
  store i1 %C8, ptr @G.13, align 1
  store i1 %C5, ptr %A6, align 1
  %G7 = getelementptr i128, ptr %A6, i128 %L5
  store i1 %C, ptr %G7, align 1
  ret i16 %b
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
  %LGV3 = load bfloat, ptr @G.12, align 2
  %A11 = alloca i1, align 1
  %L1 = load <8 x i8>, ptr %A11, align 8
  %L2 = load bfloat, ptr %A11, align 2
  store i1 false, ptr %A11, align 1
  %a = call half @llvm.roundeven.f16(half %x)
  %LGV = load half, ptr @G.6, align 2
  %C2 = fcmp ugt half %x, %LGV
  %C3 = fcmp ole half %LGV, %x
  %C = fcmp uno half %a, %a
  store i1 %C3, ptr @G.4, align 1
  %C4 = icmp eq i1 %C, %C2
  %A = alloca i1, align 1
  %L = load i16, ptr %A, align 2
  store i1 %C, ptr poison, align 1
  %C5 = fcmp ogt bfloat %L2, %LGV3
  store i1 %C5, ptr poison, align 1
  switch i16 %L, label %SW_D [
    i16 -9326, label %SW_C
    i16 -8695, label %SW_C6
    i16 -4304, label %SW_C7
    i16 13196, label %SW_C8
    i16 -1954, label %SW_C9
  ]

BB:                                               ; preds = %SW_C8, %SW_C7, %SW_C6, %SW_C, %SW_D
  store i1 poison, ptr %A, align 1
  %LGV1 = load <2 x i64>, ptr @G.8, align 16
  store i1 %C2, ptr @G.4, align 1
  %E = extractelement <2 x i64> %LGV1, i1 %C2
  store i64 %E, ptr @G.9, align 4
  store i1 %C4, ptr %A, align 1
  ret half %a

SW_D:                                             ; preds = %0
  %C6 = fcmp uno half %x, +qnan
  store i1 %C6, ptr @G.11, align 1
  br label %BB

SW_C:                                             ; preds = %0
  %1 = phi <8 x i8> [ %L1, %0 ]
  %G3 = getelementptr i1, ptr %A, i8 0
  store <8 x i8> %1, ptr %A11, align 8
  store ptr %G3, ptr %A11, align 8
  br label %BB

SW_C6:                                            ; preds = %0
  %B = add i1 %C4, %C3
  store i1 %B, ptr @G.2, align 1
  br label %BB

SW_C7:                                            ; preds = %0
  %G = getelementptr ptr, ptr %A11, i64 9223372036854775807
  %C13 = fcmp one half %a, 4.200000e+01
  store i1 %C13, ptr @G.4, align 1
  store ptr %G, ptr poison, align 8
  br label %BB

SW_C8:                                            ; preds = %SW_C8, %0
  %L12 = load i1, ptr %A11, align 1
  br i1 %L12, label %SW_C8, label %BB

SW_C9:                                            ; preds = %0
  %C1 = fcmp uge half %x, +inf
  store i1 %C1, ptr %A11, align 1
  ret half %x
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
