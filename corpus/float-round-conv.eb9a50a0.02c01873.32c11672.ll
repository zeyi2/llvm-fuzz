; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+f,+zfh,+zfa -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x float> splat (float 4.200000e+01)
@G.1 = global <4 x float> splat (float +inf)
@G.2 = global float +qnan
@G.3 = global i128 42
@G.4 = global i1 true
@G.5 = global i1 false
@G.6 = global i1 false
@G.7 = global i1 false
@G.8 = global float 4.200000e+01
@G.9 = global i32 65536
@G.10 = global <8 x i8> splat (i8 -1)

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
  %LGV1 = load i128, ptr @G.3, align 4
  %A2 = alloca ptr, align 8
  %LGV2 = load i1, ptr @G.4, align 1
  %a = call float @llvm.ceil.f32(float %x)
  %A = alloca i1, align 1
  %B = fmul float %x, 1.000000e+00
  %G = getelementptr ptr, ptr %A, i128 %LGV1
  %C4 = icmp ugt i1 %LGV2, true
  store i1 poison, ptr %A, align 1
  %LGV = load float, ptr @G.2, align 4
  store i1 %C4, ptr @G.5, align 1
  store ptr %G, ptr %A2, align 8
  store float %B, ptr @G.8, align 4
  %b = fptoui float %a to i8
  %C = fcmp ugt float %a, %LGV
  store ptr poison, ptr %A2, align 8
  store i1 %C, ptr %A, align 1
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
  %A = alloca i1, align 1
  %B = add <4 x i32> splat (i32 65536), splat (i32 42)
  store i1 false, ptr %A, align 1
  %L = load i1, ptr %A, align 1
  store <4 x i32> %B, ptr poison, align 16
  br i1 %L, label %T, label %F

BB:                                               ; preds = %F
  %a = call float @llvm.trunc.f32(float %x)
  %b = fptoui float %a to i32
  store i32 %b, ptr poison, align 4
  %C = fcmp ugt float %x, %a
  store i1 %C, ptr @G.7, align 1
  ret i32 %b

T:                                                ; preds = %0
  br i1 %L, label %T5, label %F6

BB4:                                              ; preds = %F6, %T5
  %LGV = load i32, ptr @G.9, align 4
  ret i32 %LGV

F:                                                ; preds = %0
  br label %BB

T5:                                               ; preds = %T5, %T
  br i1 %L, label %T5, label %BB4

F6:                                               ; preds = %T
  br label %BB4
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

define signext i32 @test_roundeven_si32(float %x) {
  %A = alloca <8 x i8>, align 8
  store <8 x i8> poison, ptr %A, align 8
  %LGV2 = load <8 x i8>, ptr @G.10, align 8
  %LGV1 = load <4 x float>, ptr @G.1, align 16
  %LGV = load <4 x float>, ptr @G, align 16
  %a = call float @llvm.roundeven.f32(float %x)
  %b = fptosi float %a to i32
  %S = shufflevector <4 x float> %LGV, <4 x float> %LGV1, <4 x i32> poison
  %B = add <8 x i8> splat (i8 42), %LGV2
  %C = fcmp ogt float %x, 1.000000e+00
  store <4 x float> %S, ptr @G.1, align 16
  store i1 %C, ptr poison, align 1
  store <8 x i8> %B, ptr %A, align 8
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
