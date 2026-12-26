; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+zfh,+zfa,+zfhmin,+c,+zbb -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i64 -9223372036854775808
@G.1 = global i64 42
@G.2 = global i1 false
@G.3 = global i1 false
@G.4 = global i1 true
@G.5 = global i1 true
@G.6 = global i128 0
@G.7 = global i1 true
@G.8 = global half +qnan
@G.9 = global float 4.200000e+01
@G.10 = global float 1.000000e+00
@G.11 = global i1 true
@G.12 = global ptr poison
@G.13 = global half 0.000000e+00
@G.14 = global i1 true
@G.15 = global i64 42

declare signext i8 @test_floor_si8(half)

declare signext i16 @test_floor_si16(half)

declare signext i32 @test_floor_si32(half)

declare i64 @test_floor_si64(half)

declare zeroext i8 @test_floor_ui8(half)

declare zeroext i16 @test_floor_ui16(half)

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

define i64 @test_trunc_si64(half %x) {
  %A = alloca i1, align 1
  %L2 = load half, ptr %A, align 2
  %L1 = load i32, ptr %A, align 4
  %C3 = fcmp oeq half %x, %L2
  store i1 true, ptr %A, align 1
  %G = getelementptr ptr, ptr %A, i32 %L1
  %LGV = load i1, ptr @G.3, align 1
  %a = call half @llvm.trunc.f16(half %x)
  %b = fptosi half %a to i64
  store ptr %G, ptr @G.12, align 8
  store i1 %C3, ptr %G, align 1
  br i1 %LGV, label %T, label %F

BB:                                               ; preds = %F, %T
  %L = load i1, ptr %A, align 1
  %C7 = icmp ugt i16 -1, -1
  %C = fcmp uge half %x, %a
  store i1 %C, ptr @G.4, align 1
  store i1 %C7, ptr %A, align 1
  br i1 %L, label %T2, label %F3

BB1:                                              ; preds = %BB3, %T2
  %C2 = icmp ne i16 256, 32767
  %B = fdiv half %x, %x
  store half %B, ptr @G.8, align 2
  store i1 %C2, ptr @G.2, align 1
  ret i64 %b

T:                                                ; preds = %T, %0
  br i1 %LGV, label %BB, label %T

F:                                                ; preds = %0
  br label %BB

T2:                                               ; preds = %BB
  %G6 = getelementptr half, ptr %A, i128 -170141183460469231731687303715884105728
  store ptr %G6, ptr %A, align 8
  br label %BB1

F3:                                               ; preds = %BB
  %B4 = frem half 4.200000e+01, 4.200000e+01
  store half %B4, ptr %A, align 2
  switch i1 %LGV, label %SW_D [
    i1 false, label %SW_C
    i1 true, label %SW_C4
  ]

BB3:                                              ; preds = %SW_C4, %SW_C, %SW_D
  br label %BB1

SW_D:                                             ; preds = %SW_D, %F3
  br i1 %C, label %SW_D, label %BB3

SW_C:                                             ; preds = %F3
  br label %BB3

SW_C4:                                            ; preds = %SW_C4, %F3
  br i1 %L, label %BB3, label %SW_C4
}

declare zeroext i8 @test_trunc_ui8(half)

define zeroext i16 @test_trunc_ui16(half %x) {
  %A7 = alloca i1, align 1
  store i1 true, ptr %A7, align 1
  %A = alloca i1, align 1
  %L1 = load i8, ptr %A, align 1
  %C4 = icmp slt i8 %L1, %L1
  br i1 %C4, label %T, label %F

BB:                                               ; preds = %F, %T
  %L = load i8, ptr %A, align 1
  %C6 = icmp slt i8 %L, 1
  store i1 poison, ptr %A, align 1
  %a = call half @llvm.trunc.f16(half %x)
  %b = fptoui half %a to i16
  %C2 = icmp ule i8 %L, %L1
  %C = fcmp ugt half %x, %a
  store i1 %C, ptr @G.2, align 1
  %B = fmul half %x, 1.000000e+00
  %C5 = fcmp one half %x, %a
  store i1 %C4, ptr @G.3, align 1
  store i1 %C6, ptr %A, align 1
  store half %B, ptr @G.8, align 2
  store i1 %C5, ptr @G.11, align 1
  store i1 %C2, ptr @G.7, align 1
  ret i16 %b

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %F, %0
  %L8 = load i1, ptr %A7, align 1
  br i1 %L8, label %BB, label %F
}

declare signext i32 @test_trunc_ui32(half)

declare i64 @test_trunc_ui64(half)

declare signext i8 @test_round_si8(half)

declare signext i16 @test_round_si16(half)

declare signext i32 @test_round_si32(half)

define i64 @test_round_si64(half %x) {
  %LGV2 = load i1, ptr @G.4, align 1
  %LGV1 = load i64, ptr @G.1, align 4
  %LGV = load i64, ptr @G, align 4
  br i1 %LGV2, label %T, label %F

BB:                                               ; preds = %T
  %LGV5 = load i1, ptr @G.14, align 1
  %B1 = and i1 true, %LGV5
  %LGV3 = load i128, ptr @G.6, align 4
  %C4 = icmp uge i128 -170141183460469231731687303715884105728, %LGV3
  %B = add i64 %LGV, %LGV1
  store i1 %C4, ptr @G.5, align 1
  store i1 %B1, ptr @G.7, align 1
  br i1 %LGV5, label %T2, label %F3

BB1:                                              ; preds = %F3
  ret i64 %B

T:                                                ; preds = %0
  %C5 = icmp sgt i1 %LGV2, %LGV2
  store i1 %C5, ptr @G.7, align 1
  br label %BB

F:                                                ; preds = %0
  %C = fcmp ord half %x, 4.200000e+01
  store i1 %C, ptr @G.5, align 1
  ret i64 %LGV

T2:                                               ; preds = %BB
  %C8 = fcmp one half %x, 4.200000e+01
  %LGV6 = load i64, ptr @G.15, align 4
  store i1 %C8, ptr @G.14, align 1
  ret i64 %LGV6

F3:                                               ; preds = %BB
  br label %BB1
}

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
