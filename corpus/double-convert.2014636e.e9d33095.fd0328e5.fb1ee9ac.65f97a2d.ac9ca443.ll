; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+m -O0 -code-model=small
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i64 -9223372036854775808
@G.1 = global i1 true
@G.2 = global <8 x i8> splat (i8 -1)
@G.3 = global <8 x i1> zeroinitializer
@G.4 = global i8 42
@G.5 = global double 4.200000e+01
@G.6 = global double 4.200000e+01
@G.7 = global i16 0
@G.8 = global i128 -1
@G.9 = global ptr poison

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
  %A7 = alloca i1, align 1
  store i1 poison, ptr %A7, align 1
  %A10 = alloca ptr, align 8
  store ptr poison, ptr %A10, align 8
  %A6 = alloca i1, align 1
  store i1 poison, ptr %A6, align 1
  %A2 = alloca double, align 8
  %L2 = load i8, ptr %A2, align 1
  %L = load double, ptr %A2, align 8
  %B4 = add i8 %L2, 16
  store double poison, ptr %A2, align 8
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %B1 = fadd double %a, 0.000000e+00
  %LGV = load i64, ptr @G, align 4
  %1 = fptosi double %a to i8
  store double %B1, ptr %A2, align 8
  %C1 = fcmp ogt double %B1, %L
  %B8 = fmul double %a, %a
  store i8 %B4, ptr @G.4, align 1
  switch i64 %LGV, label %SW_D [
    i64 2674986981059533135, label %SW_C
    i64 3953965463899748503, label %SW_C1
    i64 8402098550340625063, label %SW_C2
  ]

BB:                                               ; preds = %SW_C1, %SW_C, %SW_D
  %C8 = fcmp oeq double %a, %a
  store i1 %C8, ptr %A7, align 1
  ret i8 %1

SW_D:                                             ; preds = %0
  %B17 = sub i1 %C1, %C1
  %B = ashr i8 %1, %1
  %G14 = getelementptr i8, ptr %A2, i1 false
  %B9 = fadd bfloat +inf, +qnan
  store i8 %B, ptr %A, align 1
  store bfloat %B9, ptr %A6, align 2
  store ptr %G14, ptr @G.9, align 8
  store i1 %B17, ptr %A7, align 1
  br label %BB

SW_C:                                             ; preds = %0
  %G13 = getelementptr <2 x i64>, ptr %A10, i1 %C1
  %C = fcmp ogt double %L, f0x7FEFFFFFFFFFFFFF
  store i1 %C, ptr %G13, align 1
  br label %BB

SW_C1:                                            ; preds = %0
  %LGV2 = load i16, ptr @G.7, align 2
  %B6 = sdiv i8 %1, 1
  store i8 %B6, ptr %A2, align 1
  store i1 %C1, ptr %A, align 1
  %B3 = sub i16 42, %LGV2
  store double %B8, ptr @G.5, align 8
  store i16 %B3, ptr %A10, align 2
  br label %BB

SW_C2:                                            ; preds = %0
  %LGV10 = load i128, ptr @G.8, align 4
  %C5 = fcmp ueq double %a, 4.200000e+01
  %LGV1 = load double, ptr @G.6, align 8
  %C2 = fcmp ult double %a, %LGV1
  %G = getelementptr i8, ptr %A2, i8 %L2
  %C11 = icmp ugt i128 0, %LGV10
  store i1 %C2, ptr @G.1, align 1
  store i1 %C5, ptr %A6, align 1
  store ptr %G, ptr %A10, align 8
  store i1 %C11, ptr poison, align 1
  ret i8 -1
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
