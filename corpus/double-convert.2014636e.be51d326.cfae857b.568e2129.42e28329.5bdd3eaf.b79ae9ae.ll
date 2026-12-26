; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zvfh,+zicond,+zbkb -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i64 -9223372036854775808
@G.1 = global i1 true
@G.2 = global i8 0
@G.3 = global double 1.000000e+00
@G.4 = global double +inf
@G.5 = global i1 false
@G.6 = global double 0.000000e+00
@G.7 = global ptr poison

; Function Attrs: nounwind
declare float @fcvt_s_d(double) #0

; Function Attrs: nounwind
declare double @fcvt_d_s(float) #0

; Function Attrs: nounwind
declare i32 @fcvt_w_d(double) #0

; Function Attrs: nounwind
declare i32 @fcvt_w_d_sat(double) #0

; Function Attrs: nounwind
declare i32 @fcvt_wu_d(double) #0

; Function Attrs: nounwind
declare i32 @fcvt_wu_d_multiple_use(double, ptr) #0

; Function Attrs: nounwind
declare i32 @fcvt_wu_d_sat(double) #0

; Function Attrs: nounwind
declare double @fcvt_d_w(i32) #0

; Function Attrs: nounwind
declare double @fcvt_d_w_load(ptr) #0

; Function Attrs: nounwind
declare double @fcvt_d_wu(i32) #0

; Function Attrs: nounwind
declare double @fcvt_d_wu_load(ptr) #0

; Function Attrs: nounwind
declare i64 @fcvt_l_d(double) #0

; Function Attrs: nounwind
declare i64 @fcvt_l_d_sat(double) #0

; Function Attrs: nounwind
declare i64 @fcvt_lu_d(double) #0

; Function Attrs: nounwind
declare i64 @fcvt_lu_d_sat(double) #0

; Function Attrs: nounwind
declare i64 @fmv_x_d(double, double) #0

; Function Attrs: nounwind
declare double @fcvt_d_l(i64) #0

; Function Attrs: nounwind
declare double @fcvt_d_lu(i64) #0

; Function Attrs: nounwind
declare double @fmv_d_x(i64, i64) #0

; Function Attrs: nounwind
declare double @fcvt_d_w_i8(i8 signext) #0

; Function Attrs: nounwind
declare double @fcvt_d_wu_i8(i8 zeroext) #0

; Function Attrs: nounwind
declare double @fcvt_d_w_i16(i16 signext) #0

; Function Attrs: nounwind
declare double @fcvt_d_wu_i16(i16 zeroext) #0

; Function Attrs: nounwind
declare signext i32 @fcvt_d_w_demanded_bits(i32 signext, ptr) #0

; Function Attrs: nounwind
declare signext i32 @fcvt_d_wu_demanded_bits(i32 signext, ptr) #0

; Function Attrs: nounwind
declare signext i16 @fcvt_w_s_i16(double) #0

; Function Attrs: nounwind
declare signext i16 @fcvt_w_s_sat_i16(double) #0

; Function Attrs: nounwind
declare zeroext i16 @fcvt_wu_s_i16(double) #0

; Function Attrs: nounwind
declare zeroext i16 @fcvt_wu_s_sat_i16(double) #0

; Function Attrs: nounwind
define signext i8 @fcvt_w_s_i8(double %a) #0 {
  %A18 = alloca i1, align 1
  store i1 poison, ptr %A18, align 1
  %A7 = alloca i1, align 1
  store i1 false, ptr %A7, align 1
  %A5 = alloca i64, align 8
  store i64 poison, ptr %A5, align 4
  %A11 = alloca ptr, align 8
  store ptr poison, ptr %A11, align 8
  %A4 = alloca i128, align 8
  store i128 18446744073709551616, ptr %A4, align 4
  %LGV = load i64, ptr @G, align 4
  %A3 = alloca i128, align 8
  store i128 poison, ptr %A3, align 4
  %1 = fptosi double %a to i8
  %A2 = alloca i1, align 1
  %A = alloca i1, align 1
  store i1 poison, ptr %A2, align 1
  store i1 poison, ptr %A, align 1
  %L = load i128, ptr %A, align 4
  %B = or i128 %L, 0
  store i128 %B, ptr %A3, align 4
  switch i64 %LGV, label %SW_D [
    i64 2674986981059533135, label %SW_C
    i64 3953965463899748503, label %SW_C1
    i64 8402098550340625063, label %SW_C2
  ]

BB:                                               ; preds = %SW_C1, %BB1, %SW_D
  %G = getelementptr ptr, ptr %A2, i64 42
  store ptr %G, ptr %A11, align 8
  %G13 = getelementptr i1, ptr %G, i128 %B
  store ptr %G13, ptr @G.7, align 8
  ret i8 %1

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %0
  %2 = phi i64 [ 9223372036854775807, %0 ]
  %C = fcmp ogt half +qnan, +qnan
  %L5 = load i128, ptr %A4, align 4
  %B15 = xor i1 %C, false
  store i1 %B15, ptr @G.1, align 1
  %C2 = icmp uge i1 %C, false
  store i1 %C2, ptr @G.5, align 1
  %C14 = fcmp oeq double %a, f0x7FEFFFFFFFFFFFFF
  %L8 = load i1, ptr %A7, align 1
  store i64 %2, ptr poison, align 4
  store i1 %C14, ptr poison, align 1
  br i1 %L8, label %T, label %F

BB6:                                              ; preds = %F, %T
  switch i128 %L5, label %SW_D6 [
    i128 12341680129055518254, label %SW_C7
    i128 13751006844779752550, label %SW_C8
  ]

BB1:                                              ; preds = %SW_C8, %SW_C7
  %B10 = shl i1 %C, false
  %B1 = and i64 %LGV, 9223372036854775807
  store i1 %B10, ptr poison, align 1
  store i64 %B1, ptr %A5, align 4
  br label %BB

SW_C1:                                            ; preds = %0
  %C4 = icmp eq i1 false, true
  store i1 %C4, ptr %A, align 1
  br label %BB

SW_C2:                                            ; preds = %0
  %C13 = fcmp one double %a, +qnan
  %C1 = fcmp uge float 4.200000e+01, 1.401300e-45
  store i1 %C1, ptr %A2, align 1
  store i1 %C13, ptr @G.5, align 1
  ret i8 -1

SW_D6:                                            ; preds = %BB6
  %B19 = udiv i16 0, 0
  store i16 %B19, ptr poison, align 2
  ret i8 %1

SW_C7:                                            ; preds = %BB6
  %C17 = icmp uge i1 %C14, true
  store i1 %C17, ptr %A18, align 1
  br label %BB1

SW_C8:                                            ; preds = %BB6
  br label %BB1

T:                                                ; preds = %SW_C
  br label %BB6

F:                                                ; preds = %SW_C
  br label %BB6
}

; Function Attrs: nounwind
declare signext i8 @fcvt_w_s_sat_i8(double) #0

; Function Attrs: nounwind
declare zeroext i8 @fcvt_wu_s_i8(double) #0

; Function Attrs: nounwind
declare zeroext i8 @fcvt_wu_s_sat_i8(double) #0

; Function Attrs: nounwind
declare zeroext i32 @fcvt_wu_d_sat_zext(double) #0

; Function Attrs: nounwind
declare signext i32 @fcvt_w_d_sat_sext(double) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.fptosi.sat.i16.f64(double) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fptosi.sat.i32.f64(double) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.fptosi.sat.i64.f64(double) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.fptosi.sat.i8.f64(double) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.fptoui.sat.i16.f64(double) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fptoui.sat.i32.f64(double) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.fptoui.sat.i64.f64(double) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.fptoui.sat.i8.f64(double) #1

attributes #0 = { nounwind }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
