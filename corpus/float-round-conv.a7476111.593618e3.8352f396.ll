; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+f,+zvkb -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x i32> splat (i32 42)
@G.1 = global <8 x i8> zeroinitializer
@G.2 = global <8 x i8> splat (i8 16)
@G.3 = global float f0x7F7FFFFF
@G.4 = global i1 true
@G.5 = global <8 x i8> splat (i8 1)
@G.6 = global <8 x i8> splat (i8 127)
@G.7 = global i8 0
@G.8 = global i8 0
@G.9 = global i8 1

declare signext i8 @test_floor_si8(float)

declare signext i16 @test_floor_si16(float)

define signext i32 @test_floor_si32(float %x) {
  %A5 = alloca float, align 4
  store float poison, ptr %A5, align 4
  %A6 = alloca i1, align 1
  %L3 = load float, ptr %A6, align 4
  store i1 poison, ptr %A6, align 1
  %A = alloca <8 x i1>, align 1
  %L = load float, ptr %A, align 4
  store <8 x i1> poison, ptr %A, align 1
  %C5 = fcmp oge float %L, 1.000000e+00
  %LGV1 = load <8 x i8>, ptr @G.5, align 8
  %LGV = load float, ptr @G.3, align 4
  %a = call float @llvm.floor.f32(float %x)
  %b = fptosi float %a to i32
  %C = fcmp olt float %a, %LGV
  store i1 %C, ptr @G.4, align 1
  %C2 = icmp sle <8 x i8> splat (i8 16), %LGV1
  store <8 x i1> %C2, ptr %A, align 1
  %B = fdiv float %L3, 1.401300e-45
  store i1 %C5, ptr %A6, align 1
  store float %B, ptr %A5, align 4
  ret i32 %b
}

declare i64 @test_floor_si64(float)

define zeroext i8 @test_floor_ui8(float %x) {
  %A5 = alloca i1, align 1
  store i1 true, ptr %A5, align 1
  %a = call float @llvm.floor.f32(float %x)
  %A = alloca i1, align 1
  %L = load i16, ptr %A, align 2
  %C1 = fcmp ule float %x, %x
  store i1 poison, ptr %A, align 1
  switch i16 %L, label %SW_D [
    i16 23614, label %SW_C
    i16 -10065, label %SW_C2
    i16 25769, label %SW_C3
    i16 15045, label %SW_C4
  ]

BB:                                               ; preds = %SW_C4, %SW_C2, %SW_C, %SW_D
  %C = fcmp one float %x, +inf
  store i1 %C, ptr %A, align 1
  %b = fptoui float %a to i8
  store i1 %C1, ptr %A, align 1
  ret i8 %b

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %0
  br label %BB

SW_C2:                                            ; preds = %SW_C2, %0
  %L6 = load i1, ptr %A5, align 1
  br i1 %L6, label %BB, label %SW_C2

SW_C3:                                            ; preds = %0
  ret i8 1

SW_C4:                                            ; preds = %SW_C4, %0
  br i1 %C1, label %BB, label %SW_C4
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

declare signext i16 @test_roundeven_si16(float)

declare signext i32 @test_roundeven_si32(float)

declare i64 @test_roundeven_si64(float)

declare zeroext i8 @test_roundeven_ui8(float)

define zeroext i16 @test_roundeven_ui16(float %x) {
  %C = fcmp ugt float %x, +qnan
  %LGV1 = load <8 x i8>, ptr @G.1, align 8
  %a = call float @llvm.roundeven.f32(float %x)
  %B1 = and <8 x i8> %LGV1, %LGV1
  %B = mul <8 x i8> splat (i8 1), %LGV1
  %b = fptoui float %a to i16
  %B2 = fadd float %x, %a
  store <8 x i8> %B, ptr @G.2, align 8
  store <8 x i8> %B1, ptr @G.6, align 8
  store float %B2, ptr @G.3, align 4
  store i1 %C, ptr @G.4, align 1
  ret i16 %b
}

declare signext i32 @test_roundeven_ui32(float)

declare i64 @test_roundeven_ui64(float)

declare float @test_floor_float(float)

define float @test_ceil_float(float %x) {
  %A4 = alloca i1, align 1
  store i1 poison, ptr %A4, align 1
  %A1 = alloca i8, align 1
  %L2 = load i8, ptr %A1, align 1
  store i8 poison, ptr %A1, align 1
  %G = getelementptr ptr, ptr %A1, i32 1
  %LGV = load i8, ptr @G.7, align 1
  %A = alloca <4 x i1>, align 1
  %L = load i8, ptr %A, align 1
  store <4 x i1> poison, ptr %A, align 1
  %B = xor i8 %L, %LGV
  %a = call float @llvm.ceil.f32(float %x)
  %C3 = icmp ugt i8 %L2, %B
  %C = fcmp ole <4 x float> splat (float 1.000000e+00), splat (float 1.401300e-45)
  store <4 x i1> %C, ptr %A, align 1
  store i8 %B, ptr %A1, align 1
  store ptr %G, ptr %A, align 8
  store i1 %C3, ptr %A4, align 1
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
