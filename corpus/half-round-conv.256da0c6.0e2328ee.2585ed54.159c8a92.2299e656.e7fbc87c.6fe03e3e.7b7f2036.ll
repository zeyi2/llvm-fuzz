; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+zfh,+zfhmin,+zvbb,+zihintpause,+zfa,+f,+zve32x,+zcb -O3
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
@G.11 = global i16 0
@G.12 = global <8 x i8> splat (i8 -128)
@G.13 = global ptr poison

declare signext i8 @test_floor_si8(half)

declare signext i16 @test_floor_si16(half)

declare signext i32 @test_floor_si32(half)

declare i64 @test_floor_si64(half)

declare zeroext i8 @test_floor_ui8(half)

define zeroext i16 @test_floor_ui16(half %x) {
  %A7 = alloca ptr, align 8
  %L = load half, ptr %A7, align 2
  %C = fcmp ogt half %x, %x
  store ptr poison, ptr %A7, align 8
  %LGV5 = load i8, ptr @G.7, align 1
  %A4 = alloca ptr, align 8
  store ptr poison, ptr %A4, align 8
  %B7 = fadd half %L, %x
  %LGV3 = load i16, ptr @G.5, align 2
  %A = alloca i64, align 8
  store i64 poison, ptr %A, align 4
  %G = getelementptr half, ptr %A, i16 %LGV3
  %LGV = load i64, ptr @G.1, align 4
  %C2 = fcmp ogt half %x, %L
  %G1 = getelementptr i1, ptr %A7, i64 %LGV
  %B4 = or i16 %LGV3, 32767
  %B = ashr i64 %LGV, 0
  %b = fptoui half %B7 to i16
  %G5 = getelementptr <4 x float>, ptr %G, i32 -2147483648
  %G6 = getelementptr ptr, ptr %G, i8 %LGV5
  store i64 %B, ptr %A, align 4
  store i1 %C2, ptr @G.4, align 1
  store ptr %G, ptr %A4, align 8
  store ptr %G6, ptr %G1, align 8
  store i16 %B4, ptr %G6, align 2
  store ptr %G5, ptr @G.13, align 8
  store i1 %C, ptr %G5, align 1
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
  %A2 = alloca i1, align 1
  store i1 poison, ptr %A2, align 1
  %A = alloca half, align 2
  store half poison, ptr %A, align 2
  %LGV7 = load <8 x i8>, ptr @G.12, align 8
  %LGV2 = load i16, ptr @G.11, align 2
  %LGV1 = load <2 x i64>, ptr @G.8, align 16
  %LGV = load half, ptr @G.6, align 2
  %C1 = fcmp true half %x, +qnan
  %C3 = fcmp ole half %LGV, %x
  %C2 = fcmp ugt half %x, %LGV
  %a = call half @llvm.roundeven.f16(half %x)
  %E = extractelement <2 x i64> %LGV1, i1 %C2
  %C = fcmp uno half %a, %a
  store i1 %C, ptr poison, align 1
  %B = fmul half %x, %x
  store i1 %C2, ptr @G.4, align 1
  store i64 %E, ptr @G.9, align 4
  %C4 = icmp slt i64 %E, 0
  store i1 %C3, ptr @G.4, align 1
  store i1 %C4, ptr poison, align 1
  %C8 = icmp slt <8 x i8> splat (i8 1), %LGV7
  %C5 = icmp ne i16 %LGV2, 1
  store i1 %C5, ptr @G.4, align 1
  store <8 x i1> %C8, ptr poison, align 1
  store half %B, ptr %A, align 2
  store i1 %C1, ptr %A2, align 1
  %B4 = urem i1 %C1, %C
  store i1 %B4, ptr poison, align 1
  ret half %a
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
