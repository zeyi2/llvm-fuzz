; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zfh -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global i64 0
@G.2 = global double 4.940660e-324
@G.3 = global i128 -1

; Function Attrs: nounwind
define float @fcvt_s_d(double %a) #0 {
  %B = fsub double %a, f0x7FEFFFFFFFFFFFFF
  %1 = fptrunc double %a to float
  store double %B, ptr @G.2, align 8
  ret float %1
}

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
define double @fcvt_d_w_load(ptr %p) #0 {
  %a = load i32, ptr %p, align 4
  %G = getelementptr i32, ptr %p, i32 %a
  %1 = sitofp i32 %a to double
  store ptr %G, ptr poison, align 8
  ret double %1
}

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
define double @fcvt_d_lu(i64 %a) #0 {
  %LGV = load i64, ptr @G.1, align 4
  %1 = uitofp i64 %a to double
  %B = ashr i64 %a, %LGV
  store i64 %B, ptr poison, align 4
  ret double %1
}

; Function Attrs: nounwind
define double @fmv_d_x(i64 %a, i64 %b) #0 {
  %A = alloca i128, align 8
  store i128 poison, ptr %A, align 4
  %1 = bitcast i64 %a to double
  %2 = bitcast i64 %b to double
  %B = mul i128 18446744073709551616, 170141183460469231731687303715884105727
  %3 = fadd double %1, %2
  store i128 %B, ptr %A, align 4
  ret double %3
}

; Function Attrs: nounwind
define double @fcvt_d_w_i8(i8 signext %a) #0 {
  %1 = sitofp i8 %a to double
  %C = icmp ne i64 -9223372036854775808, -1
  store i1 %C, ptr @G, align 1
  %B = or i1 %C, %C
  store i1 %B, ptr @G, align 1
  ret double %1
}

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
define signext i16 @fcvt_w_s_i16(double %a) #0 {
  %A = alloca i1, align 1
  store i1 true, ptr %A, align 1
  %LGV = load i128, ptr @G.3, align 4
  %1 = fptosi double %a to i16
  switch i128 %LGV, label %SW_D [
    i128 13674258898387024385, label %SW_C
    i128 13565287003505049579, label %SW_C1
  ]

BB:                                               ; preds = %SW_C1, %SW_C, %SW_D
  ret i16 %1

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %SW_C, %0
  %LGV2 = load i1, ptr @G, align 1
  %L = load i1, ptr %A, align 1
  br i1 %L, label %SW_C, label %BB

SW_C1:                                            ; preds = %0
  br label %BB
}

; Function Attrs: nounwind
declare signext i16 @fcvt_w_s_sat_i16(double) #0

; Function Attrs: nounwind
declare zeroext i16 @fcvt_wu_s_i16(double) #0

; Function Attrs: nounwind
declare zeroext i16 @fcvt_wu_s_sat_i16(double) #0

; Function Attrs: nounwind
declare signext i8 @fcvt_w_s_i8(double) #0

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
