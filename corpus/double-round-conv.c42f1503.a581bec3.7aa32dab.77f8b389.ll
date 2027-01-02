; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zve64d,+zbb,+zicond -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global double 0.000000e+00
@G.2 = global ptr poison
@G.3 = global i1 true
@G.4 = global bfloat 9.183550e-41
@G.5 = global double f0x7FEFFFFFFFFFFFFF

declare signext i8 @test_floor_si8(double)

define signext i16 @test_floor_si16(double %x) {
  %LGV11 = load double, ptr @G.5, align 8
  %A5 = alloca i1, align 1
  store i1 false, ptr %A5, align 1
  %C10 = fcmp ueq double %x, %x
  %A1 = alloca i1, align 1
  store i1 false, ptr %A1, align 1
  %B12 = fdiv double %x, %LGV11
  %a = call double @llvm.floor.f64(double %x)
  %A = alloca i1, align 1
  %L2 = load i1, ptr %A1, align 1
  store i1 %C10, ptr @G, align 1
  switch i1 %L2, label %SW_D [
    i1 false, label %SW_C
    i1 true, label %SW_C3
  ]

BB:                                               ; preds = %SW_C3, %SW_C, %SW_D
  %B = fsub double %x, %B12
  %b = fptosi double %a to i16
  %B1 = fmul double %x, %x
  %C2 = fcmp ugt double +inf, 4.940660e-324
  %C1 = fcmp ule double %x, %B1
  %C = fcmp ult double %a, %B
  store i1 %C2, ptr %A, align 1
  store i1 poison, ptr %A, align 1
  store i1 %C, ptr @G, align 1
  store i1 %C1, ptr %A, align 1
  %C8 = icmp ne i128 0, -1
  store i1 %C8, ptr @G.3, align 1
  ret i16 %b

SW_D:                                             ; preds = %0
  %G = getelementptr ptr, ptr %A5, i1 %L2
  store ptr %G, ptr @G.2, align 8
  br label %BB

SW_C:                                             ; preds = %SW_C, %0
  %LGV = load bfloat, ptr @G.4, align 2
  %L6 = load i1, ptr %A5, align 1
  %C9 = fcmp true bfloat %LGV, 3.389530e+38
  store i1 %C9, ptr @G.3, align 1
  br i1 %L6, label %SW_C, label %BB

SW_C3:                                            ; preds = %SW_C3, %0
  br i1 %L2, label %SW_C3, label %BB
}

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
