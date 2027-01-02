; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+zfh,+zfhmin,+zvbb,+zba,+zfa -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <8 x i1> splat (i1 true)
@G.1 = global i64 0
@G.2 = global i1 false
@G.3 = global i1 true
@G.4 = global half 5.960460e-08
@G.5 = global i32 65536
@G.6 = global <4 x i32> splat (i32 -1)
@G.7 = global i64 4294967296
@G.8 = global half 6.550400e+04
@G.9 = global half +inf
@G.10 = global i16 0
@G.11 = global i1 true
@G.12 = global ptr poison

declare signext i8 @test_floor_si8(half)

declare signext i16 @test_floor_si16(half)

declare signext i32 @test_floor_si32(half)

declare i64 @test_floor_si64(half)

declare zeroext i8 @test_floor_ui8(half)

define zeroext i16 @test_floor_ui16(half %x) {
  %A4 = alloca i1, align 1
  store i1 poison, ptr %A4, align 1
  %LGV2 = load i1, ptr @G.11, align 1
  %LGV3 = load half, ptr @G.9, align 2
  %C4 = fcmp ueq half %x, %LGV3
  %A6 = alloca ptr, align 8
  store ptr poison, ptr %A6, align 8
  %LGV1 = load i32, ptr @G.5, align 4
  %A = alloca i64, align 8
  %L = load half, ptr %A, align 2
  %L5 = load i32, ptr %A, align 4
  store i64 poison, ptr %A, align 4
  br i1 %LGV2, label %T, label %F

BB:                                               ; preds = %F, %T
  %LGV = load i64, ptr @G.1, align 4
  %B1 = xor i32 %L5, %L5
  %a = call half @llvm.floor.f16(half %x)
  %B = ashr i64 %LGV, 0
  %b = fptoui half %a to i16
  %C = icmp sge i16 256, %b
  %C2 = icmp eq i32 %B1, %LGV1
  %C1 = fcmp afn uge half %x, %a
  %C7 = fcmp une half %x, %x
  store i64 %B, ptr %A, align 4
  store i1 %C, ptr @G.3, align 1
  store i1 %C7, ptr @G.2, align 1
  %C6 = fcmp une half %x, %L
  %G = getelementptr <8 x i8>, ptr %A, i32 %L5
  store i1 %C2, ptr @G.3, align 1
  store ptr %G, ptr %A6, align 8
  store i1 %C1, ptr %G, align 1
  store i1 %C4, ptr %G, align 1
  store i1 %C6, ptr %G, align 1
  ret i16 %b

T:                                                ; preds = %T, %0
  %B5 = sdiv exact i1 true, %C4
  store i1 %B5, ptr @G.2, align 1
  br i1 %LGV2, label %BB, label %T

F:                                                ; preds = %0
  %C5 = icmp sle i1 false, false
  store i1 %C5, ptr %A6, align 1
  %C3 = icmp ugt i1 %C5, %LGV2
  store i1 %C3, ptr %A4, align 1
  br label %BB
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

define zeroext i8 @test_round_ui8(half %x) {
  %A6 = alloca i1, align 1
  %L5 = load i64, ptr %A6, align 4
  store i1 true, ptr %A6, align 1
  %LGV1 = load i16, ptr @G.10, align 2
  %L7 = load i1, ptr %A6, align 1
  %B7 = add i64 -1, %L5
  store i64 %B7, ptr @G.1, align 4
  br i1 %L7, label %T, label %F

BB5:                                              ; preds = %F, %T
  %C5 = fcmp true half %x, 4.200000e+01
  %A = alloca i1, align 1
  store i1 true, ptr %A, align 1
  %B = fadd half %x, %x
  %LGV = load i64, ptr @G.7, align 4
  store half %B, ptr @G.8, align 2
  store i1 %C5, ptr %A, align 1
  switch i64 %LGV, label %SW_D [
    i64 -1032153174310460956, label %SW_C
  ]

BB:                                               ; preds = %SW_C, %SW_D
  %B3 = fadd half %x, %B
  %G = getelementptr ptr, ptr %A, i64 %LGV
  %L2 = load half, ptr %G, align 2
  %a = call half @llvm.round.f16(half %x)
  %C1 = fcmp oge half %x, %x
  %b = fptoui half %a to i8
  %B6 = shl i1 %C5, %C1
  %C3 = icmp sge i1 %C1, true
  store i1 %B6, ptr @G.2, align 1
  %C4 = fcmp ugt half %L2, %a
  store i1 %C1, ptr @G.2, align 1
  store ptr %G, ptr %A, align 8
  store i1 %C3, ptr %A, align 1
  store i1 %C4, ptr @G.2, align 1
  store half %B3, ptr %A, align 2
  ret i8 %b

SW_D:                                             ; preds = %BB5
  %1 = phi i16 [ %LGV1, %BB5 ]
  store i16 %1, ptr %A, align 2
  %G1 = getelementptr i64, ptr %A6, i16 %LGV1
  store ptr %G1, ptr @G.12, align 8
  br label %BB

SW_C:                                             ; preds = %SW_C, %BB5
  %L = load i1, ptr %A, align 1
  %B5 = fadd half %x, %x
  store half %B5, ptr %A, align 2
  br i1 %L, label %SW_C, label %BB

T:                                                ; preds = %0
  br label %BB5

F:                                                ; preds = %0
  %B1 = and i32 65536, -2147483648
  store i32 %B1, ptr @G.5, align 4
  br label %BB5
}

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
