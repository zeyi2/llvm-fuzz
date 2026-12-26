; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+zfh,+zfa,+m,+zvbb -O3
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
@G.14 = global i32 -1
@G.15 = global i8 -1
@G.16 = global ptr poison
@G.17 = global <8 x i8> splat (i8 -1)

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
  %C1 = fcmp oge half %x, %a
  store i1 %C1, ptr @G.11, align 1
  br i1 %L, label %T2, label %F3

BB1:                                              ; preds = %F3, %T2
  %LGV2 = load <8 x i8>, ptr @G.17, align 8
  %B = fdiv half %x, %x
  %B3 = ashr <8 x i8> zeroinitializer, %LGV2
  store half %B, ptr @G.8, align 2
  store <8 x i8> %B3, ptr %A, align 8
  ret i64 %b

T:                                                ; preds = %T, %0
  %B1 = fsub half %a, %a
  store half %B1, ptr %A, align 2
  br i1 %LGV, label %BB, label %T

F:                                                ; preds = %0
  br label %BB

T2:                                               ; preds = %BB
  %C2 = fcmp uge float +qnan, f0x7F7FFFFF
  %B2 = xor i8 -1, 1
  store i1 %C2, ptr poison, align 1
  store i8 %B2, ptr @G.15, align 1
  br label %BB1

F3:                                               ; preds = %BB
  br label %BB1
}

declare zeroext i8 @test_trunc_ui8(half)

define zeroext i16 @test_trunc_ui16(half %x) {
  %LGV = load i32, ptr @G.14, align 4
  %A6 = alloca ptr, align 8
  %L3 = load i8, ptr %A6, align 1
  store ptr poison, ptr %A6, align 8
  %A4 = alloca i8, align 1
  store i8 poison, ptr %A4, align 1
  %B6 = ashr i8 %L3, 1
  %A = alloca i1, align 1
  %L2 = load i8, ptr %A, align 1
  %L1 = load i8, ptr %A, align 1
  store i1 poison, ptr %A, align 1
  %G1 = getelementptr half, ptr %A, i8 %L2
  %a = call half @llvm.trunc.f16(half %x)
  %C8 = icmp ult i32 2147483647, %LGV
  %B3 = lshr i8 %L1, %L2
  %b = fptoui half %a to i16
  %C1 = fcmp uge half %x, 5.960460e-08
  %C2 = icmp ule i8 %B6, %L1
  %C3 = fcmp olt half %x, %a
  %C = fcmp ugt half %x, %a
  store i1 %C, ptr @G.2, align 1
  %C9 = fcmp ord half %x, %x
  %B = fmul half %x, 1.000000e+00
  %C5 = fcmp one half %x, %a
  store i1 %C1, ptr @G.3, align 1
  %B4 = xor i1 %C1, false
  store i1 %C3, ptr %A, align 1
  store half %B, ptr @G.8, align 2
  store i1 %C5, ptr @G.11, align 1
  %G = getelementptr i1, ptr %A, i128 18446744073709551616
  store i1 %C2, ptr @G.7, align 1
  store i8 %B3, ptr %A4, align 1
  store ptr %G, ptr %A6, align 8
  store i1 %C8, ptr %G, align 1
  store i1 %C9, ptr %G, align 1
  store i1 %B4, ptr %G, align 1
  store ptr %G1, ptr @G.16, align 8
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
