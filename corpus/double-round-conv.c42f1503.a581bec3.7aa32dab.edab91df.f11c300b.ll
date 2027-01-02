; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zve64d,+zbb -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global double 0.000000e+00
@G.2 = global double 1.000000e+00
@G.3 = global i1 false
@G.4 = global i16 -32768
@G.5 = global i64 -9223372036854775808

declare signext i8 @test_floor_si8(double)

define signext i16 @test_floor_si16(double %x) {
  %A8 = alloca i16, align 2
  store i16 42, ptr %A8, align 2
  %LGV = load double, ptr @G.2, align 8
  %A4 = alloca i1, align 1
  %C4 = fcmp olt double %x, %x
  store i1 poison, ptr %A4, align 1
  %a = call double @llvm.floor.f64(double %x)
  %A = alloca i1, align 1
  %L = load double, ptr %A, align 8
  %b = fptosi double %a to i16
  %B1 = fmul double %x, %x
  %C2 = fcmp ugt double +inf, 4.940660e-324
  %C1 = fcmp ule double %x, %B1
  %C = fcmp ult double %a, 1.000000e+00
  store i1 %C2, ptr %A, align 1
  store i1 poison, ptr %A, align 1
  %L9 = load i16, ptr %A8, align 2
  switch i16 %L9, label %SW_D [
    i16 5657, label %SW_C
    i16 6505, label %SW_C10
    i16 -1575, label %SW_C11
    i16 18748, label %SW_C12
    i16 13889, label %SW_C13
    i16 18517, label %SW_C14
    i16 17632, label %SW_C15
    i16 -15119, label %SW_C16
  ]

BB:                                               ; preds = %SW_C16, %SW_C14, %SW_C13, %SW_C12, %SW_C11, %SW_C10, %SW_C, %SW_D
  store i1 %C, ptr @G, align 1
  %C5 = fcmp uge double %a, %LGV
  %C3 = fcmp une double %x, %L
  store i1 %C1, ptr %A, align 1
  store i1 %C3, ptr %A4, align 1
  store i1 %C4, ptr @G, align 1
  store i1 %C5, ptr @G, align 1
  %C6 = fcmp olt double %L, %x
  store i1 %C6, ptr @G.3, align 1
  ret i16 %b

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %0
  br label %BB

SW_C10:                                           ; preds = %0
  %LGV19 = load i64, ptr @G.5, align 4
  %C20 = icmp ule i64 9223372036854775807, %LGV19
  store i1 %C20, ptr %A8, align 1
  br label %BB

SW_C11:                                           ; preds = %0
  br label %BB

SW_C12:                                           ; preds = %0
  br label %BB

SW_C13:                                           ; preds = %SW_C13, %0
  br i1 %C1, label %BB, label %SW_C13

SW_C14:                                           ; preds = %0
  br label %BB

SW_C15:                                           ; preds = %0
  %LGV18 = load i16, ptr @G.4, align 2
  ret i16 %LGV18

SW_C16:                                           ; preds = %SW_C16, %0
  %C21 = fcmp ogt double %L, 1.000000e+00
  store i1 %C21, ptr @G.3, align 1
  br i1 %C2, label %SW_C16, label %BB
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
