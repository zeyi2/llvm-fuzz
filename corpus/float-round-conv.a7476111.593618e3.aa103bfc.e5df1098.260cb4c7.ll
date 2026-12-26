; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+f,+zvkb -O3 -code-model=small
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
@G.10 = global i1 true
@G.11 = global i1 true

declare signext i8 @test_floor_si8(float)

declare signext i16 @test_floor_si16(float)

declare signext i32 @test_floor_si32(float)

declare i64 @test_floor_si64(float)

define zeroext i8 @test_floor_ui8(float %x) {
  %A5 = alloca i1, align 1
  store i1 poison, ptr %A5, align 1
  %a = call float @llvm.floor.f32(float %x)
  %C1 = fcmp ugt float %x, %x
  %LGV1 = load i8, ptr @G.9, align 1
  %LGV = load i8, ptr @G.8, align 1
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %A7 = alloca i1, align 1
  store i1 poison, ptr %A7, align 1
  %C = fcmp one float %x, +inf
  %C5 = icmp slt i1 %C1, %C1
  store i1 %C5, ptr %A, align 1
  %C2 = icmp ugt i8 %LGV, %LGV1
  br i1 %C2, label %T, label %F

BB:                                               ; preds = %F, %T
  store i1 %C2, ptr %A, align 1
  store i1 %C, ptr %A, align 1
  %C4 = fcmp oeq float %x, %a
  store i1 %C1, ptr @G.10, align 1
  store i1 %C4, ptr @G.4, align 1
  %B4 = sub i1 %C4, %C5
  %C6 = fcmp oge double +inf, 4.940660e-324
  %b = fptoui float %a to i8
  store i1 %C6, ptr %A7, align 1
  store i1 %B4, ptr %A5, align 1
  ret i8 %b

T:                                                ; preds = %0
  %C7 = icmp sle i1 %C1, true
  %C3 = fcmp oeq float %x, %x
  store i1 %C3, ptr @G.4, align 1
  store i1 %C7, ptr @G.11, align 1
  br label %BB

F:                                                ; preds = %0
  %B = sdiv i8 0, %LGV1
  store i8 %B, ptr @G.7, align 1
  br label %BB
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
