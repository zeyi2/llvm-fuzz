; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+zfh,+zfhmin,+zvbb,+zihintpause,+zfa,+m,+a,+c,+zbkb -O1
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
@G.11 = global i1 false
@G.12 = global i128 -170141183460469231731687303715884105728
@G.13 = global i1 true
@G.14 = global i1 true
@G.15 = global half 0.000000e+00

declare signext i8 @test_floor_si8(half)

declare signext i16 @test_floor_si16(half)

declare signext i32 @test_floor_si32(half)

declare i64 @test_floor_si64(half)

declare zeroext i8 @test_floor_ui8(half)

define zeroext i16 @test_floor_ui16(half %x) {
  %LGV4 = load i128, ptr @G.12, align 4
  %A7 = alloca ptr, align 8
  %L = load half, ptr %A7, align 2
  store ptr poison, ptr %A7, align 8
  %LGV5 = load i8, ptr @G.7, align 1
  %A4 = alloca ptr, align 8
  %B2 = fadd half %x, %L
  %L2 = load i128, ptr %A4, align 4
  %L1 = load half, ptr %A4, align 2
  store ptr poison, ptr %A4, align 8
  %LGV3 = load i16, ptr @G.5, align 2
  %B5 = lshr i128 %L2, %LGV4
  %C3 = fcmp olt half %x, %L1
  %A = alloca i64, align 8
  %C = fcmp ueq half %x, %L1
  store i64 poison, ptr %A, align 4
  %C1 = fcmp one half %L, %x
  %G = getelementptr half, ptr %A, i16 %LGV3
  %LGV = load i64, ptr @G.1, align 4
  %a = call half @llvm.floor.f16(half %x)
  %B = ashr i64 %LGV, 0
  %C4 = fcmp ult half %x, %x
  %C2 = icmp sle i64 %LGV, %LGV
  %b = fptoui half %a to i16
  %G6 = getelementptr ptr, ptr %G, i8 %LGV5
  store i64 %B, ptr %A, align 4
  store i1 %C2, ptr @G.4, align 1
  store ptr %G, ptr %A4, align 8
  store ptr %G6, ptr %A7, align 8
  store i1 %C3, ptr @G.2, align 1
  store i1 %C1, ptr %G6, align 1
  store i128 %B5, ptr %G, align 4
  store i1 %C, ptr @G.11, align 1
  store i1 %C4, ptr %G6, align 1
  store half %B2, ptr @G.15, align 2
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
