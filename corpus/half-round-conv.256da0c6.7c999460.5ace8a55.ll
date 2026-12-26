; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+zfh,+zfhmin,+zvbb,+zba,+zbs -O3 -code-model=medium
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

define signext i8 @test_floor_si8(half %x) {
  %A = alloca half, align 2
  %C1 = fcmp ueq half %x, 5.960460e-08
  store half poison, ptr %A, align 2
  %LGV = load half, ptr @G.4, align 2
  %C = icmp ugt <8 x i8> splat (i8 -128), splat (i8 16)
  %a = call half @llvm.floor.f16(half %x)
  %b = fptosi half %a to i8
  %B = fdiv half %a, %LGV
  store <8 x i1> %C, ptr @G, align 1
  store half %B, ptr %A, align 2
  store i1 %C1, ptr poison, align 1
  ret i8 %b
}

declare signext i16 @test_floor_si16(half)

declare signext i32 @test_floor_si32(half)

declare i64 @test_floor_si64(half)

declare zeroext i8 @test_floor_ui8(half)

define zeroext i16 @test_floor_ui16(half %x) {
  %A6 = alloca ptr, align 8
  store ptr poison, ptr %A6, align 8
  %LGV1 = load i32, ptr @G.5, align 4
  %A = alloca i64, align 8
  %L5 = load i32, ptr %A, align 4
  store i64 poison, ptr %A, align 4
  %LGV = load i64, ptr @G.1, align 4
  %a = call half @llvm.floor.f16(half %x)
  %B = ashr i64 %LGV, 0
  %b = fptoui half %a to i16
  %C = icmp sge i16 256, %b
  %C2 = icmp eq i32 0, %LGV1
  %C1 = fcmp uge half %x, %a
  store i64 %B, ptr %A, align 4
  store i1 %C, ptr @G.3, align 1
  store i1 %C1, ptr @G.2, align 1
  %G = getelementptr <8 x i8>, ptr %A, i32 %L5
  store i1 %C2, ptr @G.3, align 1
  store ptr %G, ptr %A6, align 8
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

define zeroext i8 @test_round_ui8(half %x) {
  %A = alloca i1, align 1
  store i1 true, ptr %A, align 1
  %LGV = load i64, ptr @G.7, align 4
  switch i64 %LGV, label %SW_D [
    i64 -1032153174310460956, label %SW_C
  ]

BB:                                               ; preds = %SW_C, %SW_D
  %a = call half @llvm.round.f16(half %x)
  %C = fcmp une half %a, 4.200000e+01
  %C1 = fcmp oge half %x, %x
  %b = fptoui half %a to i8
  store i1 %C, ptr @G.2, align 1
  store i1 %C1, ptr @G.2, align 1
  ret i8 %b

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %SW_C, %0
  %L = load i1, ptr %A, align 1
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

define half @test_roundeven_half(half %x) {
  %LGV = load i1, ptr @G.3, align 1
  %a = call half @llvm.roundeven.f16(half %x)
  %C = fcmp uno half %a, %a
  store i1 %C, ptr poison, align 1
  br i1 %LGV, label %T, label %F

BB:                                               ; preds = %F, %T
  ret half %a

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %0
  %LGV1 = load <4 x i32>, ptr @G.6, align 16
  %B = and <4 x i32> splat (i32 2147483647), %LGV1
  store <4 x i32> %B, ptr poison, align 16
  br label %BB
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
