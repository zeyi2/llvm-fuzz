; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+zfhmin,+zvbb,+zihintpause -O3 -code-model=medium
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <8 x i1> splat (i1 true)
@G.1 = global i64 0
@G.2 = global i1 false
@G.3 = global i1 true
@G.4 = global half 5.960460e-08
@G.5 = global <4 x float> splat (float 1.401300e-45)
@G.6 = global ptr poison
@G.7 = global i1 true
@G.8 = global i1 false
@G.9 = global half 6.550400e+04

declare signext i8 @test_floor_si8(half)

declare signext i16 @test_floor_si16(half)

declare signext i32 @test_floor_si32(half)

declare i64 @test_floor_si64(half)

declare zeroext i8 @test_floor_ui8(half)

define zeroext i16 @test_floor_ui16(half %x) {
  %A11 = alloca i1, align 1
  store i1 true, ptr %A11, align 1
  %A9 = alloca i1, align 1
  %G = getelementptr ptr, ptr %A9, i16 32767
  store i1 true, ptr %A9, align 1
  %A2 = alloca i32, align 4
  store i32 0, ptr %A2, align 4
  %A = alloca i64, align 8
  store i64 poison, ptr %A, align 4
  %LGV = load i64, ptr @G.1, align 4
  %a = call half @llvm.floor.f16(half %x)
  %B = ashr i64 %LGV, 0
  %b = fptoui half %a to i16
  %C = icmp sge i16 256, %b
  %C1 = fcmp uge half %x, %a
  store i64 %B, ptr %A, align 4
  store i1 %C, ptr @G.3, align 1
  %B2 = lshr i16 %b, %b
  %B1 = udiv i16 %b, 256
  store i1 %C1, ptr @G.2, align 1
  %L3 = load i32, ptr %A2, align 4
  store ptr %G, ptr @G.6, align 8
  switch i32 %L3, label %SW_D [
    i32 1804695562, label %SW_C
    i32 -427940336, label %SW_C4
    i32 -1060750947, label %SW_C5
    i32 15869379, label %SW_C6
    i32 214744346, label %SW_C7
    i32 -751706016, label %SW_C8
  ]

BB:                                               ; preds = %SW_C7, %SW_C6, %SW_C5, %SW_C4, %SW_C, %SW_D
  store i16 %B1, ptr poison, align 2
  ret i16 %B2

SW_D:                                             ; preds = %SW_D, %0
  %L10 = load i1, ptr %A9, align 1
  %B17 = sdiv i1 %L10, true
  store i1 %B17, ptr @G.7, align 1
  br i1 %L10, label %BB, label %SW_D

SW_C:                                             ; preds = %SW_C, %0
  %L12 = load i1, ptr %A11, align 1
  br i1 %L12, label %BB, label %SW_C

SW_C4:                                            ; preds = %SW_C4, %0
  br i1 %C, label %SW_C4, label %BB

SW_C5:                                            ; preds = %SW_C5, %0
  %C4 = fcmp true half 6.550400e+04, %x
  store i1 %C4, ptr %A11, align 1
  br i1 %C1, label %SW_C5, label %BB

SW_C6:                                            ; preds = %0
  %LGV1 = load half, ptr @G.9, align 2
  %C2 = fcmp ugt half %x, %LGV1
  store i1 %C2, ptr %A11, align 1
  br label %BB

SW_C7:                                            ; preds = %0
  br label %BB

SW_C8:                                            ; preds = %0
  ret i16 1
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
  %a = call half @llvm.round.f16(half %x)
  %C1 = fcmp une half %a, %a
  %C = fcmp une half %a, 4.200000e+01
  %C2 = fcmp ord half %x, +qnan
  %b = fptoui half %a to i8
  store i1 %C, ptr @G.2, align 1
  store i1 %C2, ptr @G.2, align 1
  %B = xor i1 %C2, true
  store i1 %B, ptr @G.2, align 1
  store i1 %C1, ptr @G.3, align 1
  ret i8 %b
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
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV = load i1, ptr @G.3, align 1
  %a = call reassoc half @llvm.roundeven.f16(half %x)
  %C = fcmp uno half %a, %a
  store i1 %C, ptr poison, align 1
  br i1 %LGV, label %T, label %F

BB:                                               ; preds = %F, %T
  ret half %a

T:                                                ; preds = %0
  %LGV2 = load i1, ptr @G.8, align 1
  %C2 = fcmp ule half %x, 5.960460e-08
  %C5 = icmp ne i1 %C2, %LGV2
  store i1 %C2, ptr @G.3, align 1
  %C4 = icmp eq i1 %C, %C2
  store i1 %C4, ptr poison, align 1
  store i1 %C5, ptr %A, align 1
  br label %BB

F:                                                ; preds = %0
  %LGV1 = load <4 x float>, ptr @G.5, align 16
  %C3 = fcmp true <4 x float> %LGV1, splat (float 4.200000e+01)
  store <4 x i1> %C3, ptr poison, align 1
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
