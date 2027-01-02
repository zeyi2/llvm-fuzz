; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+f,+zvbb,+m -O1 -code-model=medium
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global float +qnan
@G.1 = global i1 false
@G.2 = global i1 false
@G.3 = global float 1.000000e+00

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

define zeroext i8 @test_ceil_ui8(float %x) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV = load float, ptr @G.3, align 4
  %C1 = fcmp one float %x, %LGV
  %a = call float @llvm.ceil.f32(float %x)
  %C = fcmp olt float %a, 4.200000e+01
  %C3 = icmp sge i1 %C1, true
  %b = fptoui float %a to i8
  store i1 %C, ptr @G.1, align 1
  store i1 %C1, ptr poison, align 1
  store i1 %C3, ptr %A, align 1
  ret i8 %b
}

define zeroext i16 @test_ceil_ui16(float %x) {
  %A = alloca float, align 4
  store float poison, ptr %A, align 4
  %B1 = fdiv float %x, 1.000000e+00
  %LGV = load float, ptr @G, align 4
  %C = fcmp olt float %LGV, %x
  %a = call float @llvm.ceil.f32(float %x)
  %B = fsub float %a, %x
  %b = fptoui float %B to i16
  store i1 %C, ptr @G.1, align 1
  store float %B1, ptr %A, align 4
  ret i16 %b
}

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
  %C = fcmp une float %x, %x
  %a = call float @llvm.round.f32(float %x)
  %b = fptoui float %a to i8
  store i1 %C, ptr @G.2, align 1
  %C1 = fcmp oeq float %x, %a
  %B = mul i16 -1, -1
  store i16 %B, ptr poison, align 2
  store i1 %C1, ptr @G.1, align 1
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

declare signext i32 @test_roundeven_ui32(float)

declare i64 @test_roundeven_ui64(float)

declare float @test_floor_float(float)

declare float @test_ceil_float(float)

declare float @test_trunc_float(float)

declare float @test_round_float(float)

declare float @test_roundeven_float(float)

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
