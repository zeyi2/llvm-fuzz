; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zcb,+zba,+zbb -O3 -code-model=medium
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x i32> splat (i32 -1)
@G.1 = global double 1.000000e+00
@G.2 = global i1 true
@G.3 = global double 1.000000e+00
@G.4 = global i1 true

define signext i8 @test_floor_si8(double %x) {
  %A7 = alloca i1, align 1
  store i1 poison, ptr %A7, align 1
  %A4 = alloca <4 x i1>, align 1
  store <4 x i1> poison, ptr %A4, align 1
  %A = alloca double, align 8
  %L = load <4 x i1>, ptr %A, align 1
  store double poison, ptr %A, align 8
  %LGV1 = load double, ptr @G.3, align 8
  %LGV = load <4 x i32>, ptr @G, align 16
  %B = fdiv double %x, 4.200000e+01
  %C = icmp sge <4 x i32> %LGV, splat (i32 65536)
  %a = call double @llvm.floor.f64(double %x)
  %b = fptosi double %a to i8
  %B3 = sdiv <4 x i1> %C, %L
  store <4 x i1> %C, ptr poison, align 1
  %C6 = fcmp uno double %LGV1, %LGV1
  %C2 = fcmp ult double %x, %LGV1
  store i1 %C2, ptr poison, align 1
  store double %B, ptr %A, align 8
  store <4 x i1> %B3, ptr %A4, align 1
  store i1 %C6, ptr %A7, align 1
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
  %A2 = alloca i1, align 1
  store i1 poison, ptr %A2, align 1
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
  ret i16 %b

SW_D:                                             ; preds = %SW_D, %0
  br i1 %LGV1, label %SW_D, label %BB

SW_C:                                             ; preds = %0
  %C1 = fcmp ord double %x, %x
  store i1 %C1, ptr %A2, align 1
  br label %BB

SW_C2:                                            ; preds = %SW_C2, %0
  %LGV3 = load i1, ptr @G.4, align 1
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
