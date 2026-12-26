; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zcb,+zba -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x i32> splat (i32 -1)
@G.1 = global double 1.000000e+00
@G.2 = global i1 true
@G.3 = global double 1.000000e+00
@G.4 = global i1 true
@G.5 = global i64 -9223372036854775808
@G.6 = global i64 9223372036854775807
@G.7 = global double 4.940660e-324
@G.8 = global i1 false
@G.9 = global <4 x float> splat (float 1.000000e+00)
@G.10 = global i8 0
@G.11 = global i32 42

define signext i8 @test_floor_si8(double %x) {
  %LGV9 = load i32, ptr @G.11, align 4
  %LGV6 = load <4 x float>, ptr @G.9, align 16
  %A8 = alloca i1, align 1
  %L10 = load i32, ptr %A8, align 4
  %B11 = ashr i32 %LGV9, %L10
  %L = load <4 x float>, ptr %A8, align 16
  store i1 poison, ptr %A8, align 1
  %A5 = alloca double, i32 %B11, align 8
  store double poison, ptr %A5, align 8
  %LGV2 = load i64, ptr @G.5, align 4
  %C8 = fcmp olt <4 x float> %L, %LGV6
  %A = alloca double, align 8
  %L1 = load i16, ptr %A, align 2
  %C5 = fcmp ord double %x, %x
  store double poison, ptr %A, align 8
  %LGV1 = load double, ptr @G.3, align 8
  %LGV = load <4 x i32>, ptr @G, align 16
  %B = fdiv double %x, 4.200000e+01
  %C7 = icmp ne i64 %LGV2, %LGV2
  %C = icmp sge <4 x i32> %LGV, splat (i32 65536)
  %a = call double @llvm.floor.f64(double %x)
  %b = fptosi double %a to i8
  store <4 x i1> %C, ptr poison, align 1
  %B4 = fsub double %x, +qnan
  %B3 = sub i64 9223372036854775807, %LGV2
  %C2 = fcmp ult double %x, %LGV1
  store i1 %C2, ptr poison, align 1
  store double %B, ptr %A, align 8
  store i64 %B3, ptr @G.6, align 4
  store double %B4, ptr %A5, align 8
  store i1 %C7, ptr %A8, align 1
  %C3 = icmp uge i16 -1, %L1
  store i1 %C3, ptr @G.8, align 1
  store i1 %C5, ptr @G.8, align 1
  store <4 x i1> %C8, ptr %A, align 1
  ret i8 %b
}

declare signext i16 @test_floor_si16(double)

declare signext i32 @test_floor_si32(double)

declare i64 @test_floor_si64(double)

declare zeroext i8 @test_floor_ui8(double)

declare zeroext i16 @test_floor_ui16(double)

declare signext i32 @test_floor_ui32(double)

declare i64 @test_floor_ui64(double)

declare signext i8 @test_ceil_si8(double)

declare signext i16 @test_ceil_si16(double)

declare signext i32 @test_ceil_si32(double)

declare i64 @test_ceil_si64(double)

declare zeroext i8 @test_ceil_ui8(double)

declare zeroext i16 @test_ceil_ui16(double)

declare signext i32 @test_ceil_ui32(double)

declare i64 @test_ceil_ui64(double)

declare signext i8 @test_trunc_si8(double)

define signext i16 @test_trunc_si16(double %x) {
  %A2 = alloca ptr, align 8
  store ptr poison, ptr %A2, align 8
  %A = alloca i1, align 1
  store i1 false, ptr %A, align 1
  %LGV1 = load i1, ptr @G.2, align 1
  %L = load i1, ptr %A, align 1
  switch i1 %L, label %SW_D [
    i1 false, label %SW_C
    i1 true, label %SW_C2
  ]

BB:                                               ; preds = %SW_C2, %SW_C, %SW_D
  %LGV = load double, ptr @G.1, align 8
  %C = fcmp une double %x, %LGV
  %a = call double @llvm.trunc.f64(double %x)
  %b = fptosi double %a to i16
  store i1 %C, ptr @G.2, align 1
  store i1 %C, ptr @G.2, align 1
  %C1 = icmp ne i1 %LGV1, %C
  store i1 %C1, ptr %A, align 1
  ret i16 %b

SW_D:                                             ; preds = %SW_D, %0
  %B = fdiv double %x, %x
  store double %B, ptr @G.7, align 8
  %B3 = shl i8 16, 127
  store i8 %B3, ptr @G.10, align 1
  br i1 %LGV1, label %SW_D, label %BB

SW_C:                                             ; preds = %0
  %C6 = fcmp oeq double %x, 1.000000e+00
  store i1 %C6, ptr @G.4, align 1
  br label %BB

SW_C2:                                            ; preds = %SW_C2, %0
  %LGV3 = load i1, ptr @G.4, align 1
  %G = getelementptr <4 x float>, ptr %A, i1 %LGV3
  store ptr %G, ptr %A2, align 8
  %C5 = fcmp ole double %x, %x
  store i1 %C5, ptr poison, align 1
  br i1 %LGV3, label %SW_C2, label %BB
}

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

declare double @test_trunc_double(double)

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
