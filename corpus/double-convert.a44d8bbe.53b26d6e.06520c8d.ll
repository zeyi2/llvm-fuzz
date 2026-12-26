; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zicond,+zfa,+zvbb,+zbb,+m -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global double 4.940660e-324
@G.2 = global i32 65536
@G.3 = global i1 true
@G.4 = global <4 x i1> splat (i1 true)

; Function Attrs: nounwind
declare float @fcvt_s_d(double) #0

; Function Attrs: nounwind
declare double @fcvt_d_s(float) #0

; Function Attrs: nounwind
declare i32 @fcvt_w_d(double) #0

; Function Attrs: nounwind
declare i32 @fcvt_wu_d(double) #0

; Function Attrs: nounwind
declare i32 @fcvt_wu_d_multiple_use(double, ptr) #0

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
declare i64 @fcvt_lu_d(double) #0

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
define double @fcvt_d_wu_i8(i8 zeroext %a) #0 {
  %A3 = alloca i1, align 1
  %L = load <4 x i1>, ptr %A3, align 1
  store i1 false, ptr %A3, align 1
  %A = alloca <4 x i1>, align 1
  store <4 x i1> poison, ptr %A, align 1
  %1 = uitofp i8 %a to double
  %C2 = fcmp ogt <4 x float> splat (float +qnan), splat (float +qnan)
  %C = icmp sle i8 %a, %a
  store i1 %C, ptr @G, align 1
  %S = shufflevector <4 x i1> %C2, <4 x i1> %L, <4 x i32> poison
  %L4 = load i1, ptr %A3, align 1
  store <4 x i1> %S, ptr @G.4, align 1
  br i1 %L4, label %T, label %F

BB:                                               ; preds = %F, %T
  %C1 = fcmp olt double %1, +qnan
  store i1 %C1, ptr @G, align 1
  store <4 x i1> %C2, ptr %A, align 1
  ret double %1

T:                                                ; preds = %T, %0
  %LGV = load i1, ptr @G.3, align 1
  br i1 %LGV, label %T, label %BB

F:                                                ; preds = %0
  %B = fsub <4 x float> splat (float 4.200000e+01), splat (float +qnan)
  store <4 x float> %B, ptr poison, align 16
  br label %BB
}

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
declare zeroext i16 @fcvt_wu_s_i16(double) #0

; Function Attrs: nounwind
declare signext i8 @fcvt_w_s_i8(double) #0

; Function Attrs: nounwind
define zeroext i8 @fcvt_wu_s_i8(double %a) #0 {
  %A2 = alloca ptr, align 8
  store ptr poison, ptr %A2, align 8
  %A = alloca i1, align 1
  %L1 = load i32, ptr %A, align 4
  %G = getelementptr <4 x float>, ptr %A, i32 %L1
  store i1 poison, ptr %A, align 1
  %LGV = load double, ptr @G.1, align 8
  %C3 = fcmp one double %a, %LGV
  %C = fcmp ult double %a, %LGV
  %1 = fptoui double %a to i8
  store i1 %C, ptr @G, align 1
  store i1 %C3, ptr %A, align 1
  store ptr %G, ptr %A2, align 8
  ret i8 %1
}

; Function Attrs: nounwind
declare i32 @fcvt_w_d_sat(double) #0

; Function Attrs: nounwind
declare i32 @fcvt_wu_d_sat(double) #0

; Function Attrs: nounwind
declare i64 @fcvt_l_d_sat(double) #0

; Function Attrs: nounwind
declare i64 @fcvt_lu_d_sat(double) #0

; Function Attrs: nounwind
define signext i16 @fcvt_w_s_sat_i16(double %a) #0 {
start:
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV = load i32, ptr @G.2, align 4
  %0 = tail call i16 @llvm.fptosi.sat.i16.f64(double %a)
  %C = fcmp ueq double %a, +qnan
  %C2 = icmp uge i1 %C, %C
  %C5 = fcmp olt double 1.000000e+00, %a
  %B = lshr i16 %0, -32768
  store i16 %B, ptr poison, align 2
  store i1 %C2, ptr @G, align 1
  switch i32 %LGV, label %SW_D [
    i32 -1514281211, label %SW_C
    i32 -766543968, label %SW_C3
    i32 -111386432, label %SW_C4
  ]

BB:                                               ; preds = %SW_C4, %SW_C3, %SW_C, %SW_D
  ret i16 %0

SW_D:                                             ; preds = %start
  br label %BB

SW_C:                                             ; preds = %start
  br label %BB

SW_C3:                                            ; preds = %SW_C3, %start
  %B1 = fadd double %a, %a
  store double %B1, ptr poison, align 8
  %C3 = fcmp uge double %B1, %a
  store i1 %C3, ptr %A, align 1
  br i1 %C5, label %BB, label %SW_C3

SW_C4:                                            ; preds = %start
  br label %BB
}

; Function Attrs: nounwind
declare zeroext i16 @fcvt_wu_s_sat_i16(double) #0

; Function Attrs: nounwind
declare signext i8 @fcvt_w_s_sat_i8(double) #0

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
