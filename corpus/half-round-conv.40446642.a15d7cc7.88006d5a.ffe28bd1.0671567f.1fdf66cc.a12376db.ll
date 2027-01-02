; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+zfh,+zfa,+zvfh,+m -O2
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
@G.14 = global i64 42
@G.15 = global half +qnan
@G.16 = global ptr poison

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
  %A2 = alloca i1, align 1
  store i1 poison, ptr %A2, align 1
  %A = alloca i1, align 1
  %L1 = load i32, ptr %A, align 4
  store i1 true, ptr %A, align 1
  %G = getelementptr ptr, ptr %A, i32 %L1
  %LGV = load i1, ptr @G.3, align 1
  %a = call half @llvm.trunc.f16(half %x)
  %b = fptosi half %a to i64
  store ptr %G, ptr @G.12, align 8
  br i1 %LGV, label %T, label %F

BB:                                               ; preds = %F, %T
  %L = load i1, ptr %A, align 1
  %C = fcmp uge half %x, %a
  store i1 %C, ptr @G.4, align 1
  br i1 %L, label %T2, label %F3

BB1:                                              ; preds = %F3, %T2
  %B = fdiv half %x, %x
  %B4 = xor i1 %C, %LGV
  store half %B, ptr @G.8, align 2
  store i1 %B4, ptr @G.5, align 1
  ret i64 %b

T:                                                ; preds = %T, %0
  %G2 = getelementptr double, ptr %A, i64 %b
  store ptr %G2, ptr @G.16, align 8
  br i1 %LGV, label %BB, label %T

F:                                                ; preds = %0
  br label %BB

T2:                                               ; preds = %BB
  br label %BB1

F3:                                               ; preds = %BB
  %C1 = fcmp uno half %x, %x
  store i1 %C1, ptr %A2, align 1
  br label %BB1
}

declare zeroext i8 @test_trunc_ui8(half)

define zeroext i16 @test_trunc_ui16(half %x) {
  %LGV5 = load half, ptr @G.15, align 2
  %C4 = fcmp uno half %x, %x
  %A = alloca i1, align 1
  %L2 = load i64, ptr %A, align 4
  store i1 poison, ptr %A, align 1
  %B6 = fsub half %x, %LGV5
  %a = call half @llvm.trunc.f16(half %x)
  %b = fptoui half %a to i16
  %C1 = fcmp uge half %x, 5.960460e-08
  %C3 = fcmp olt half %x, %a
  %C = fcmp ugt half %x, %a
  store i1 %C, ptr @G.2, align 1
  %B4 = urem i64 %L2, 0
  %C5 = fcmp one half %x, %a
  store i1 %C1, ptr @G.3, align 1
  store i1 %C3, ptr %A, align 1
  store half %B6, ptr @G.8, align 2
  store i1 %C5, ptr @G.11, align 1
  store i1 %C4, ptr @G.7, align 1
  store i64 %B4, ptr @G.14, align 4
  ret i16 %b
}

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
