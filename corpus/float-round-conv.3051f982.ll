; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+f -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global i64 4294967296
@G.2 = global i1 true
@G.3 = global i1 true
@G.4 = global i1 false

declare signext i8 @test_floor_si8(float)

define signext i16 @test_floor_si16(float %x) {
  %a = call float @llvm.floor.f32(float %x)
  %b = fptosi float %a to i16
  %C = fcmp une float %a, 1.000000e+00
  store i1 %C, ptr @G, align 1
  ret i16 %b
}

declare signext i32 @test_floor_si32(float)

declare i64 @test_floor_si64(float)

declare zeroext i8 @test_floor_ui8(float)

declare zeroext i16 @test_floor_ui16(float)

declare signext i32 @test_floor_ui32(float)

declare i64 @test_floor_ui64(float)

declare signext i8 @test_ceil_si8(float)

declare signext i16 @test_ceil_si16(float)

declare signext i32 @test_ceil_si32(float)

define i64 @test_ceil_si64(float %x) {
  %LGV = load i64, ptr @G.1, align 4
  %C = icmp eq i64 %LGV, -1
  %a = call float @llvm.ceil.f32(float %x)
  %b = fptosi float %a to i64
  store i1 %C, ptr @G, align 1
  ret i64 %b
}

declare zeroext i8 @test_ceil_ui8(float)

declare zeroext i16 @test_ceil_ui16(float)

declare signext i32 @test_ceil_ui32(float)

declare i64 @test_ceil_ui64(float)

declare signext i8 @test_trunc_si8(float)

declare signext i16 @test_trunc_si16(float)

declare signext i32 @test_trunc_si32(float)

define i64 @test_trunc_si64(float %x) {
  %a = call float @llvm.trunc.f32(float %x)
  %b = fptosi float %a to i64
  %C = icmp sge i64 %b, -1
  store i1 %C, ptr @G.4, align 1
  ret i64 %b
}

declare zeroext i8 @test_trunc_ui8(float)

declare zeroext i16 @test_trunc_ui16(float)

declare signext i32 @test_trunc_ui32(float)

declare i64 @test_trunc_ui64(float)

declare signext i8 @test_round_si8(float)

declare signext i16 @test_round_si16(float)

declare signext i32 @test_round_si32(float)

declare i64 @test_round_si64(float)

declare zeroext i8 @test_round_ui8(float)

declare zeroext i16 @test_round_ui16(float)

declare signext i32 @test_round_ui32(float)

declare i64 @test_round_ui64(float)

declare signext i8 @test_roundeven_si8(float)

define signext i16 @test_roundeven_si16(float %x) {
  %LGV1 = load i1, ptr @G.2, align 1
  %C = icmp ugt i1 true, %LGV1
  %a = call float @llvm.roundeven.f32(float %x)
  %b = fptosi float %a to i16
  store i1 %C, ptr @G.3, align 1
  ret i16 %b
}

declare signext i32 @test_roundeven_si32(float)

declare i64 @test_roundeven_si64(float)

declare zeroext i8 @test_roundeven_ui8(float)

define zeroext i16 @test_roundeven_ui16(float %x) {
  %B = ashr i64 4294967296, 42
  %C = fcmp ult half 5.960460e-08, +qnan
  %a = call float @llvm.roundeven.f32(float %x)
  %b = fptoui float %a to i16
  store i1 %C, ptr @G, align 1
  store i64 %B, ptr poison, align 4
  ret i16 %b
}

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
