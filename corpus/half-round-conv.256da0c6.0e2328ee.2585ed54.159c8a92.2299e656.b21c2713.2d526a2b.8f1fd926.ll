; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+zfh,+zfhmin,+zvbb,+zfa,+zba -O2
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
@G.12 = global half 1.000000e+00
@G.13 = global i64 0
@G.14 = global half 6.550400e+04
@G.15 = global float 1.000000e+00

declare signext i8 @test_floor_si8(half)

declare signext i16 @test_floor_si16(half)

declare signext i32 @test_floor_si32(half)

declare i64 @test_floor_si64(half)

declare zeroext i8 @test_floor_ui8(half)

define zeroext i16 @test_floor_ui16(half %x) {
  %LGV2 = load half, ptr @G.14, align 2
  %LGV9 = load i64, ptr @G.13, align 4
  %LGV6 = load half, ptr @G.12, align 2
  %A7 = alloca ptr, align 8
  store ptr poison, ptr %A7, align 8
  %LGV5 = load i8, ptr @G.7, align 1
  %A4 = alloca ptr, align 8
  store ptr poison, ptr %A4, align 8
  %LGV3 = load i16, ptr @G.5, align 2
  %A = alloca i64, align 8
  store i64 poison, ptr %A, align 4
  %G = getelementptr half, ptr %A, i16 %LGV3
  %L = load i1, ptr %G, align 1
  %G5 = getelementptr ptr, ptr %A4, i1 %L
  %LGV = load i64, ptr @G.1, align 4
  %C = fcmp oge half %x, %LGV2
  %a = call half @llvm.floor.f16(half %x)
  %B10 = xor i64 %LGV, %LGV9
  %B4 = sub i1 %C, false
  %B = ashr i64 %LGV, 0
  %C4 = fcmp true half %LGV6, %x
  %b = fptoui half %a to i16
  %G6 = getelementptr ptr, ptr %G, i8 %LGV5
  store i64 %B, ptr %A, align 4
  store i1 %C4, ptr @G.4, align 1
  store ptr %G, ptr %A4, align 8
  store ptr %G6, ptr %A7, align 8
  store i1 %B4, ptr @G.2, align 1
  store i64 %B10, ptr %G6, align 4
  store ptr %G5, ptr %G6, align 8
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
  %A = alloca <2 x i64>, align 16
  store <2 x i64> poison, ptr %A, align 16
  %LGV2 = load float, ptr @G.15, align 4
  %LGV1 = load <2 x i64>, ptr @G.8, align 16
  %LGV = load half, ptr @G.6, align 2
  %C3 = fcmp oge half %LGV, %x
  %C2 = fcmp ugt half %x, %LGV
  %a = call half @llvm.roundeven.f16(half %x)
  %E6 = extractelement <2 x i64> %LGV1, i1 %C3
  %C1 = fcmp ult half %LGV, 4.200000e+01
  %E = extractelement <2 x i64> %LGV1, i1 %C2
  %B = lshr <2 x i64> %LGV1, %LGV1
  %C = fcmp uno half %a, %a
  store i1 %C, ptr poison, align 1
  store i1 %C2, ptr @G.4, align 1
  store i64 %E, ptr @G.9, align 4
  store i1 %C3, ptr @G.4, align 1
  %C4 = fcmp oeq float +inf, %LGV2
  store i1 %C1, ptr poison, align 1
  store i1 %C4, ptr @G.11, align 1
  store i64 %E6, ptr @G.1, align 4
  store <2 x i64> %B, ptr %A, align 16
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
