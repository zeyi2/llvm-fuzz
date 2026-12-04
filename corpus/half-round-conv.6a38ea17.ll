; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+zfhmin,+v -O1 -code-model=small
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i8 -1
@G.1 = global half 1.000000e+00
@G.2 = global i1 false
@G.3 = global half 6.550400e+04

declare signext i8 @test_floor_si8(half)

declare signext i16 @test_floor_si16(half)

declare signext i32 @test_floor_si32(half)

define i64 @test_floor_si64(half %x) {
  %a = call half @llvm.floor.f16(half %x)
  %b = fptosi half %a to i64
  %C = fcmp olt half %x, 1.000000e+00
  store i1 %C, ptr @G.2, align 1
  ret i64 %b
}

define zeroext i8 @test_floor_ui8(half %x) {
  %C = fcmp olt half %x, 6.550400e+04
  %a = call half @llvm.floor.f16(half %x)
  %b = fptoui half %a to i8
  store i1 %C, ptr @G.2, align 1
  ret i8 %b
}

define zeroext i16 @test_floor_ui16(half %x) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %B = udiv i1 false, false
  %a = call half @llvm.floor.f16(half %x)
  %b = fptoui half %a to i16
  store i1 %B, ptr %A, align 1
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

define i64 @test_round_ui64(half %x) {
  %a = call half @llvm.round.f16(half %x)
  %b = fptoui half %a to i64
  store half %a, ptr @G.3, align 2
  ret i64 %b
}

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

define half @test_round_half(half %x) {
  %A3 = alloca i1, align 1
  store i1 false, ptr %A3, align 1
  %A = alloca i1, align 1
  store i1 true, ptr %A, align 1
  %LGV = load i8, ptr @G, align 1
  switch i8 %LGV, label %SW_D [
    i8 -92, label %SW_C
    i8 92, label %SW_C1
    i8 -14, label %SW_C2
  ]

BB:                                               ; preds = %SW_C2, %SW_C, %SW_D
  %a = call half @llvm.round.f16(half %x)
  ret half %a

SW_D:                                             ; preds = %SW_D, %0
  %L = load i1, ptr %A, align 1
  br i1 %L, label %BB, label %SW_D

SW_C:                                             ; preds = %SW_C, %0
  %L4 = load i1, ptr %A3, align 1
  br i1 %L4, label %SW_C, label %BB

SW_C1:                                            ; preds = %0
  %LGV5 = load half, ptr @G.1, align 2
  ret half %LGV5

SW_C2:                                            ; preds = %0
  br label %BB
}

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
