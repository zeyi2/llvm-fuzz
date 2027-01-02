; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+f,+zihintpause,+zfh -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global float 1.000000e+00
@G.1 = global i1 true
@G.2 = global i1 true
@G.3 = global i1 false
@G.4 = global float 4.200000e+01
@G.5 = global <2 x i64> splat (i64 -9223372036854775808)
@G.6 = global <2 x i64> splat (i64 4294967296)
@G.7 = global <4 x i32> splat (i32 2147483647)
@G.8 = global <4 x i1> zeroinitializer
@G.9 = global <4 x i1> zeroinitializer
@G.10 = global i32 42

declare signext i8 @test_floor_si8(float)

declare signext i16 @test_floor_si16(float)

declare signext i32 @test_floor_si32(float)

declare i64 @test_floor_si64(float)

declare zeroext i8 @test_floor_ui8(float)

declare zeroext i16 @test_floor_ui16(float)

declare signext i32 @test_floor_ui32(float)

declare i64 @test_floor_ui64(float)

declare signext i8 @test_ceil_si8(float)

declare signext i16 @test_ceil_si16(float)

declare signext i32 @test_ceil_si32(float)

declare i64 @test_ceil_si64(float)

declare zeroext i8 @test_ceil_ui8(float)

declare zeroext i16 @test_ceil_ui16(float)

declare signext i32 @test_ceil_ui32(float)

declare i64 @test_ceil_ui64(float)

declare signext i8 @test_trunc_si8(float)

declare signext i16 @test_trunc_si16(float)

declare signext i32 @test_trunc_si32(float)

declare i64 @test_trunc_si64(float)

declare zeroext i8 @test_trunc_ui8(float)

declare zeroext i16 @test_trunc_ui16(float)

declare signext i32 @test_trunc_ui32(float)

declare i64 @test_trunc_ui64(float)

declare signext i8 @test_round_si8(float)

declare signext i16 @test_round_si16(float)

declare signext i32 @test_round_si32(float)

declare i64 @test_round_si64(float)

define zeroext i8 @test_round_ui8(float %x) {
  %A = alloca i1, align 1
  %L = load i32, ptr %A, align 4
  store i1 poison, ptr %A, align 1
  %LGV1 = load float, ptr @G.4, align 4
  %B = lshr i32 %L, 2147483647
  %a = call float @llvm.round.f32(float %x)
  %C = fcmp une float %a, %LGV1
  %b = fptoui float %a to i8
  store i1 %C, ptr %A, align 1
  store i32 %B, ptr @G.10, align 4
  ret i8 %b
}

declare zeroext i16 @test_round_ui16(float)

declare signext i32 @test_round_ui32(float)

declare i64 @test_round_ui64(float)

declare signext i8 @test_roundeven_si8(float)

declare signext i16 @test_roundeven_si16(float)

declare signext i32 @test_roundeven_si32(float)

declare i64 @test_roundeven_si64(float)

declare zeroext i8 @test_roundeven_ui8(float)

declare zeroext i16 @test_roundeven_ui16(float)

define signext i32 @test_roundeven_ui32(float %x) {
  %LGV = load float, ptr @G, align 4
  %a = call float @llvm.roundeven.f32(float %x)
  %C3 = fcmp oge float %LGV, 4.200000e+01
  %C1 = fcmp ord float %a, %a
  %b = fptoui float %a to i32
  %C = fcmp false float %a, %LGV
  store i1 %C, ptr @G.1, align 1
  store i1 %C1, ptr @G.1, align 1
  store i1 %C3, ptr poison, align 1
  ret i32 %b
}

declare i64 @test_roundeven_ui64(float)

declare float @test_floor_float(float)

declare float @test_ceil_float(float)

declare float @test_trunc_float(float)

declare float @test_round_float(float)

define float @test_roundeven_float(float %x) {
  %LGV3 = load <4 x i32>, ptr @G.7, align 16
  %LGV2 = load <2 x i64>, ptr @G.5, align 16
  %B = ashr <2 x i64> splat (i64 -1), %LGV2
  %LGV = load i1, ptr @G.2, align 1
  %C = icmp ugt i1 %LGV, true
  %a = call float @llvm.roundeven.f32(float %x)
  %C4 = icmp eq <4 x i32> splat (i32 -2147483648), %LGV3
  store i1 %C, ptr @G.3, align 1
  store <2 x i64> %B, ptr @G.6, align 16
  %B5 = and <4 x i1> %C4, zeroinitializer
  store <4 x i1> %C4, ptr @G.8, align 1
  store <4 x i1> %B5, ptr @G.9, align 1
  ret float %a
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.ceil.f32(float) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.floor.f32(float) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.round.f32(float) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.roundeven.f32(float) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.trunc.f32(float) #0

attributes #0 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
