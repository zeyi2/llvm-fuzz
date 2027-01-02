; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zve64d,+zbb,+zbkb -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global double 0.000000e+00
@G.2 = global i8 -1
@G.3 = global i8 -1
@G.4 = global i1 true
@G.5 = global i1 true

declare signext i8 @test_floor_si8(double)

define signext i16 @test_floor_si16(double %x) {
  %A7 = alloca i1, align 1
  store i1 poison, ptr %A7, align 1
  %A4 = alloca i1, align 1
  store i1 poison, ptr %A4, align 1
  %a = call double @llvm.floor.f64(double %x)
  %A = alloca i1, align 1
  %C3 = icmp ne i128 0, -1
  %L = load i1, ptr %A, align 1
  %b = fptosi double %a to i16
  store i1 %C3, ptr %A4, align 1
  store i1 %C3, ptr %A7, align 1
  br i1 %L, label %T, label %F

BB:                                               ; preds = %F, %T
  %LGV5 = load i8, ptr @G.3, align 1
  %LGV = load i8, ptr @G.2, align 1
  %B1 = fmul double %x, %x
  %C2 = fcmp ugt double +inf, 4.940660e-324
  %C1 = fcmp ule double %x, %B1
  %C6 = icmp sle i8 %LGV, %LGV5
  %C = fcmp ult double %a, 1.000000e+00
  store i1 %C2, ptr %A, align 1
  store i1 poison, ptr %A, align 1
  store i1 %C, ptr @G, align 1
  store i1 %C1, ptr %A, align 1
  store i1 %C6, ptr %A4, align 1
  store i1 %C6, ptr @G.4, align 1
  ret i16 %b

T:                                                ; preds = %0
  %C4 = icmp sle i16 %b, 1
  store i1 %C4, ptr %A7, align 1
  br label %BB

F:                                                ; preds = %0
  %B = fmul double %x, %a
  store double %B, ptr @G.1, align 8
  %C5 = fcmp ogt double %B, %x
  store i1 %C5, ptr @G.5, align 1
  br label %BB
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
