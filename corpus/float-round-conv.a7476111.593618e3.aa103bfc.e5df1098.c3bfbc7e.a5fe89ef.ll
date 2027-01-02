; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+f,+zvkb,+c,+zbb -O3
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
@G.11 = global i16 1
@G.12 = global double 1.000000e+00

declare signext i8 @test_floor_si8(float)

declare signext i16 @test_floor_si16(float)

declare signext i32 @test_floor_si32(float)

declare i64 @test_floor_si64(float)

define zeroext i8 @test_floor_ui8(float %x) {
  %A12 = alloca i1, align 1
  store i1 poison, ptr %A12, align 1
  %LGV5 = load i16, ptr @G.11, align 2
  %A5 = alloca i1, align 1
  store i1 true, ptr %A5, align 1
  %A7 = alloca i1, align 1
  store i1 poison, ptr %A7, align 1
  %C1 = fcmp ugt float %x, %x
  %C5 = icmp slt i1 %C1, %C1
  %LGV1 = load i8, ptr @G.9, align 1
  %LGV = load i8, ptr @G.8, align 1
  %C2 = icmp ugt i8 %LGV, %LGV1
  %B6 = add i16 1, %LGV5
  %a = call float @llvm.floor.f32(float %x)
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %C = fcmp one float %x, +inf
  store i1 %C5, ptr %A, align 1
  store i16 %B6, ptr %A, align 2
  br i1 %C2, label %T, label %F

BB:                                               ; preds = %F, %T
  %1 = phi double [ %LGV7, %F ], [ 0.000000e+00, %T ]
  %L = load i1, ptr %A5, align 1
  store double %1, ptr @G.12, align 8
  br i1 %L, label %T2, label %F3

BB1:                                              ; preds = %T2
  store i1 %C, ptr %A, align 1
  %b = fptoui float %a to i8
  %C6 = fcmp oge double +inf, 4.940660e-324
  store i1 %C2, ptr %A, align 1
  %C4 = fcmp oeq float %x, %a
  store i1 %C4, ptr @G.4, align 1
  store i1 %C1, ptr @G.10, align 1
  store i1 %C6, ptr %A7, align 1
  %C3 = icmp ule i128 0, 18446744073709551616
  store i1 %C3, ptr %A5, align 1
  %C9 = icmp slt i1 %C4, %C6
  store i1 %C9, ptr %A5, align 1
  ret i8 %b

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %0
  %LGV7 = load double, ptr @G.12, align 8
  %B = sdiv i8 0, %LGV1
  %C11 = fcmp ole float %x, %x
  store i8 %B, ptr @G.7, align 1
  store i1 %C11, ptr %A12, align 1
  br label %BB

T2:                                               ; preds = %BB
  br label %BB1

F3:                                               ; preds = %BB
  ret i8 %LGV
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
