; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+f,+zbs -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x i32> splat (i32 42)
@G.1 = global <8 x i8> zeroinitializer
@G.2 = global <8 x i8> splat (i8 16)
@G.3 = global float f0x7F7FFFFF
@G.4 = global i1 true
@G.5 = global i1 true
@G.6 = global i1 true

declare signext i8 @test_floor_si8(float)

declare signext i16 @test_floor_si16(float)

declare signext i32 @test_floor_si32(float)

declare i64 @test_floor_si64(float)

define zeroext i8 @test_floor_ui8(float %x) {
  %A = alloca i1, align 1
  %L = load i1, ptr %A, align 1
  store i1 poison, ptr %A, align 1
  %C = fcmp one float %x, +inf
  %a = call float @llvm.floor.f32(float %x)
  %C2 = fcmp ult float %x, +inf
  %C3 = fcmp false float %x, %a
  %b = fptoui float %a to i8
  store i1 %C, ptr %A, align 1
  %C1 = icmp sge i1 %L, %C
  store i1 %C1, ptr @G.5, align 1
  store i1 %C2, ptr @G.6, align 1
  store i1 %C3, ptr @G.6, align 1
  ret i8 %b
}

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

define signext i32 @test_trunc_ui32(float %x) {
  %A = alloca float, align 4
  %L3 = load i8, ptr %A, align 1
  store float poison, ptr %A, align 4
  %C = fcmp olt float %x, %x
  %LGV = load <4 x i32>, ptr @G, align 16
  %a = call float @llvm.trunc.f32(float %x)
  %B = sub <4 x i32> %LGV, zeroinitializer
  %G = getelementptr i32, ptr %A, i8 %L3
  %b = fptoui float %a to i32
  store <4 x i32> %B, ptr @G, align 16
  %B2 = fadd float %x, %x
  store float %B2, ptr %G, align 4
  store i1 %C, ptr @G.6, align 1
  ret i32 %b
}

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

declare signext i16 @test_roundeven_si16(float)

declare signext i32 @test_roundeven_si32(float)

declare i64 @test_roundeven_si64(float)

declare zeroext i8 @test_roundeven_ui8(float)

declare zeroext i16 @test_roundeven_ui16(float)

declare signext i32 @test_roundeven_ui32(float)

declare i64 @test_roundeven_ui64(float)

declare float @test_floor_float(float)

define float @test_ceil_float(float %x) {
  %A4 = alloca i1, align 1
  store i1 poison, ptr %A4, align 1
  %A2 = alloca float, align 4
  store float poison, ptr %A2, align 4
  %B = fsub float %x, %x
  %a = call float @llvm.ceil.f32(float %x)
  store float %B, ptr @G.3, align 4
  %A = alloca <4 x i1>, align 1
  store <4 x i1> poison, ptr %A, align 1
  %C3 = fcmp une float %x, %B
  %C = fcmp ole <4 x float> splat (float 1.000000e+00), splat (float 1.401300e-45)
  store <4 x i1> %C, ptr %A, align 1
  %B1 = fsub float %x, %x
  store float %B1, ptr %A2, align 4
  store i1 %C3, ptr %A4, align 1
  %C5 = icmp eq i1 false, %C3
  store i1 %C5, ptr poison, align 1
  ret float %a
}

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
