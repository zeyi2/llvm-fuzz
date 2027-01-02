; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+f -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x float> splat (float 4.200000e+01)
@G.1 = global <4 x float> splat (float +inf)
@G.2 = global float +qnan
@G.3 = global i128 42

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
  %A2 = alloca ptr, align 8
  store ptr poison, ptr %A2, align 8
  %LGV1 = load i128, ptr @G.3, align 4
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV = load float, ptr @G.2, align 4
  %G = getelementptr ptr, ptr %A, i128 %LGV1
  %a = call float @llvm.ceil.f32(float %x)
  %b = fptoui float %a to i8
  %C = fcmp ugt float %a, %LGV
  store i1 %C, ptr %A, align 1
  store ptr %G, ptr %A2, align 8
  ret i8 %b
}

declare zeroext i16 @test_ceil_ui16(float)

declare signext i32 @test_ceil_ui32(float)

declare i64 @test_ceil_ui64(float)

declare signext i8 @test_trunc_si8(float)

declare signext i16 @test_trunc_si16(float)

declare signext i32 @test_trunc_si32(float)

declare i64 @test_trunc_si64(float)

declare zeroext i8 @test_trunc_ui8(float)

declare zeroext i16 @test_trunc_ui16(float)

define signext i32 @test_trunc_ui32(float %x) {
  %a = call float @llvm.trunc.f32(float %x)
  %b = fptoui float %a to i32
  store i32 %b, ptr poison, align 4
  ret i32 %b
}

declare i64 @test_trunc_ui64(float)

define signext i8 @test_round_si8(float %x) {
  %A = alloca float, align 4
  store float poison, ptr %A, align 4
  %a = call float @llvm.round.f32(float %x)
  %B = fsub float %x, %x
  %b = fptosi float %a to i8
  store float %B, ptr %A, align 4
  ret i8 %b
}

declare signext i16 @test_round_si16(float)

declare signext i32 @test_round_si32(float)

declare i64 @test_round_si64(float)

declare zeroext i8 @test_round_ui8(float)

declare zeroext i16 @test_round_ui16(float)

declare signext i32 @test_round_ui32(float)

declare i64 @test_round_ui64(float)

declare signext i8 @test_roundeven_si8(float)

declare signext i16 @test_roundeven_si16(float)

define signext i32 @test_roundeven_si32(float %x) {
  %LGV1 = load <4 x float>, ptr @G.1, align 16
  %LGV = load <4 x float>, ptr @G, align 16
  %a = call float @llvm.roundeven.f32(float %x)
  %b = fptosi float %a to i32
  %S = shufflevector <4 x float> %LGV, <4 x float> %LGV1, <4 x i32> poison
  store <4 x float> %S, ptr @G.1, align 16
  ret i32 %b
}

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
