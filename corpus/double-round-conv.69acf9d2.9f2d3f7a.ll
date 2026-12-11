; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d -O1 -code-model=small
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x float> splat (float f0x7F7FFFFF)
@G.1 = global <4 x float> splat (float 1.401300e-45)
@G.2 = global <4 x i1> zeroinitializer
@G.3 = global i1 false
@G.4 = global <2 x i64> splat (i64 4294967296)
@G.6 = global i1 true

declare signext i8 @test_floor_si8(double)

declare signext i16 @test_floor_si16(double)

declare signext i32 @test_floor_si32(double)

declare i64 @test_floor_si64(double)

declare zeroext i8 @test_floor_ui8(double)

declare zeroext i16 @test_floor_ui16(double)

declare signext i32 @test_floor_ui32(double)

declare i64 @test_floor_ui64(double)

define signext i8 @test_ceil_si8(double %x) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %a = call double @llvm.ceil.f64(double %x)
  %b = fptosi double %a to i8
  %C1 = fcmp uno double %a, %a
  %C = fcmp ole double %x, %a
  store i1 %C, ptr %A, align 1
  store i1 %C1, ptr @G.3, align 1
  ret i8 %b
}

declare signext i16 @test_ceil_si16(double)

declare signext i32 @test_ceil_si32(double)

declare i64 @test_ceil_si64(double)

declare zeroext i8 @test_ceil_ui8(double)

declare zeroext i16 @test_ceil_ui16(double)

declare signext i32 @test_ceil_ui32(double)

define i64 @test_ceil_ui64(double %x) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %C1 = icmp uge i16 0, 0
  %C = fcmp oeq double f0x7FEFFFFFFFFFFFFF, 4.200000e+01
  %a = call double @llvm.ceil.f64(double %x)
  %b = fptoui double %a to i64
  store i1 %C, ptr @G.6, align 1
  store i1 %C1, ptr %A, align 1
  ret i64 %b
}

declare signext i8 @test_trunc_si8(double)

declare signext i16 @test_trunc_si16(double)

declare signext i32 @test_trunc_si32(double)

declare i64 @test_trunc_si64(double)

declare zeroext i8 @test_trunc_ui8(double)

declare zeroext i16 @test_trunc_ui16(double)

declare signext i32 @test_trunc_ui32(double)

declare i64 @test_trunc_ui64(double)

declare signext i8 @test_round_si8(double)

declare signext i16 @test_round_si16(double)

declare signext i32 @test_round_si32(double)

declare i64 @test_round_si64(double)

declare zeroext i8 @test_round_ui8(double)

declare zeroext i16 @test_round_ui16(double)

declare signext i32 @test_round_ui32(double)

declare i64 @test_round_ui64(double)

declare signext i8 @test_roundeven_si8(double)

declare signext i16 @test_roundeven_si16(double)

declare signext i32 @test_roundeven_si32(double)

declare i64 @test_roundeven_si64(double)

declare zeroext i8 @test_roundeven_ui8(double)

declare zeroext i16 @test_roundeven_ui16(double)

declare signext i32 @test_roundeven_ui32(double)

declare i64 @test_roundeven_ui64(double)

declare double @test_floor_double(double)

declare double @test_ceil_double(double)

define double @test_trunc_double(double %x) {
  %A4 = alloca i64, align 8
  store i64 poison, ptr %A4, align 4
  %A = alloca i1, align 1
  %L = load i64, ptr %A, align 4
  store i1 poison, ptr %A, align 1
  %C1 = fcmp oeq bfloat +inf, 4.200000e+01
  %a = call double @llvm.trunc.f64(double %x)
  %B3 = and i64 %L, 0
  %C = fcmp ule double %a, %a
  %B = add i1 %C1, true
  store i1 %C, ptr @G.3, align 1
  store i1 %C1, ptr poison, align 1
  store i1 %B, ptr %A, align 1
  store i64 %B3, ptr %A4, align 4
  ret double %a
}

declare double @test_round_double(double)

declare double @test_roundeven_double(double)

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.ceil.f64(double) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.floor.f64(double) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.round.f64(double) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.roundeven.f64(double) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.trunc.f64(double) #0

attributes #0 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
