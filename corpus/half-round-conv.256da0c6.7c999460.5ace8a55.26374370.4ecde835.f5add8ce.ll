; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+zfh,+zfhmin,+zvbb,+zba,+zbs,+zcb,+zfa,+m,+zihintpause -O1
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
@G.8 = global half 5.960460e-08
@G.9 = global i1 false
@G.10 = global i8 127
@G.11 = global i1 true
@G.12 = global <2 x i64> splat (i64 9223372036854775807)

define signext i8 @test_floor_si8(half %x) {
  %A8 = alloca i1, align 1
  store i1 poison, ptr %A8, align 1
  %A4 = alloca i1, align 1
  store i1 false, ptr %A4, align 1
  %A2 = alloca i1, align 1
  store i1 true, ptr %A2, align 1
  %A14 = alloca i1, align 1
  store i1 poison, ptr %A14, align 1
  %A5 = alloca i1, align 1
  store i1 true, ptr %A5, align 1
  %LGV2 = load half, ptr @G.8, align 2
  %C2 = fcmp une half %x, %x
  %A = alloca half, align 2
  %C13 = icmp eq i64 42, 9223372036854775807
  %C1 = fcmp ueq half %x, 5.960460e-08
  store half poison, ptr %A, align 2
  %LGV = load half, ptr @G.4, align 2
  %C = icmp ugt <8 x i8> splat (i8 -128), splat (i8 16)
  %a = call half @llvm.floor.f16(half %x)
  %L6 = load i1, ptr %A5, align 1
  store i1 %C13, ptr %A14, align 1
  switch i1 %L6, label %SW_D [
    i1 true, label %SW_C
    i1 false, label %SW_C7
  ]

BB:                                               ; preds = %SW_D
  %b = fptosi half %a to i8
  %B = fdiv half %a, %LGV
  store <8 x i1> %C, ptr @G, align 1
  store half %B, ptr %A, align 2
  store i1 %C1, ptr poison, align 1
  %B3 = fsub half %B, %LGV2
  %C6 = fcmp false half %x, %LGV2
  store i1 %C2, ptr @G.2, align 1
  store half %B3, ptr @G.8, align 2
  store i1 %C6, ptr poison, align 1
  ret i8 %b

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %0
  %L = load i1, ptr %A2, align 1
  br i1 %L, label %T, label %F

BB1:                                              ; preds = %F, %T
  %LGV8 = load i8, ptr @G.10, align 1
  ret i8 %LGV8

SW_C7:                                            ; preds = %0
  %C7 = fcmp ueq half %x, 4.200000e+01
  store i1 %C7, ptr %A8, align 1
  ret i8 0

T:                                                ; preds = %SW_C
  br label %BB1

F:                                                ; preds = %F, %SW_C
  %L5 = load i1, ptr %A4, align 1
  br i1 %L5, label %BB1, label %F
}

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
  %LGV3 = load <2 x i64>, ptr @G.12, align 16
  %C6 = fcmp uno half %x, +inf
  %A4 = alloca i64, align 8
  store i64 poison, ptr %A4, align 4
  %B4 = and <2 x i64> zeroinitializer, %LGV3
  %A = alloca i1, align 1
  %L1 = load half, ptr %A, align 2
  %C4 = fcmp uge half %x, %x
  %B = fadd half %x, %L1
  store i1 true, ptr %A, align 1
  %LGV = load i64, ptr @G.7, align 4
  store half %B, ptr @G.4, align 2
  store i1 %C4, ptr @G.9, align 1
  store i1 %C6, ptr @G.9, align 1
  store <2 x i64> %B4, ptr %A, align 16
  switch i64 %LGV, label %SW_D [
    i64 -1032153174310460956, label %SW_C
  ]

BB:                                               ; preds = %SW_C, %SW_D
  %LGV8 = load i1, ptr @G.11, align 1
  %a = call half @llvm.round.f16(half %x)
  %C5 = fcmp uge half %a, %L1
  %C = fcmp une half %a, 4.200000e+01
  %C1 = fcmp oge half %x, %x
  %B9 = and i1 %C1, %LGV8
  %b = fptoui half %a to i8
  store i1 %C, ptr @G.2, align 1
  %B3 = mul i64 %LGV, 1
  store i1 %C1, ptr @G.2, align 1
  %B1 = fmul half %B, +inf
  store i64 %B3, ptr %A4, align 4
  store i1 %C5, ptr @G.3, align 1
  store half %B1, ptr %A4, align 2
  store i1 %B9, ptr @G.9, align 1
  ret i8 %b

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %SW_C, %0
  %C3 = fcmp uno half %x, %x
  %L = load i1, ptr %A, align 1
  store i1 %C3, ptr %A4, align 1
  br i1 %L, label %SW_C, label %BB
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
