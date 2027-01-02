; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 false
@G.1 = global double +qnan
@G.2 = global double 4.940660e-324
@G.3 = global <8 x i8> splat (i8 127)
@G.4 = global <8 x i1> splat (i1 true)

declare signext i8 @test_floor_si8(double)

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

declare signext i16 @test_trunc_si16(double)

declare signext i32 @test_trunc_si32(double)

declare i64 @test_trunc_si64(double)

declare zeroext i8 @test_trunc_ui8(double)

define zeroext i16 @test_trunc_ui16(double %x) {
  %A2 = alloca i64, align 8
  store i64 0, ptr %A2, align 4
  %A = alloca i1, align 1
  %L1 = load i64, ptr %A, align 4
  %L = load i64, ptr %A, align 4
  store i1 poison, ptr %A, align 1
  %LGV = load double, ptr @G.1, align 8
  %C = fcmp uge double %LGV, 1.000000e+00
  %L3 = load i64, ptr %A2, align 4
  switch i64 %L3, label %SW_D [
    i64 -5726642436576748867, label %SW_C
  ]

BB:                                               ; preds = %SW_C, %SW_D
  %a = call double @llvm.trunc.f64(double %x)
  %B = fadd double %a, %LGV
  %b = fptoui double %a to i16
  %G = getelementptr double, ptr %A, i64 %L
  store double %B, ptr @G.2, align 8
  store i1 %C, ptr %G, align 1
  ret i16 %b

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %SW_C, %0
  br i1 %C, label %BB, label %SW_C
}

declare signext i32 @test_trunc_ui32(double)

declare i64 @test_trunc_ui64(double)

declare signext i8 @test_round_si8(double)

declare signext i16 @test_round_si16(double)

define signext i32 @test_round_si32(double %x) {
  %LGV = load <8 x i8>, ptr @G.3, align 8
  %C = fcmp une double %x, 0.000000e+00
  %C2 = icmp ugt <8 x i8> %LGV, splat (i8 42)
  %a = call double @llvm.round.f64(double %x)
  %b = fptosi double %a to i32
  store i1 %C, ptr @G, align 1
  store <8 x i1> %C2, ptr @G.4, align 1
  ret i32 %b
}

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
