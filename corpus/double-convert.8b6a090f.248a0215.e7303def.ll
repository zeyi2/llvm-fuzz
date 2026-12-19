; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zihintpause,+zicond,+zfh -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x float> splat (float +inf)
@G.1 = global <4 x i1> zeroinitializer
@G.2 = global double +inf
@G.3 = global double 0.000000e+00
@G.4 = global ptr poison
@G.5 = global double +qnan
@G.6 = global i1 false
@G.7 = global double f0x7FEFFFFFFFFFFFFF
@G.8 = global i128 -170141183460469231731687303715884105728
@G.9 = global <8 x i8> zeroinitializer
@G.10 = global <8 x i1> splat (i1 true)
@G.11 = global i1 true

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
define signext i16 @fcvt_w_s_i16(double %a) #0 {
  %A3 = alloca i1, align 1
  store i1 poison, ptr %A3, align 1
  %A = alloca i8, align 1
  store i8 -1, ptr %A, align 1
  %LGV = load double, ptr @G.5, align 8
  %1 = fptosi double %a to i16
  %L = load i8, ptr %A, align 1
  switch i8 %L, label %SW_D [
    i8 122, label %SW_C
    i8 -65, label %SW_C1
    i8 96, label %SW_C2
  ]

BB:                                               ; preds = %SW_C2, %SW_C, %SW_D
  %C = fcmp oeq double %a, %LGV
  store i1 %C, ptr @G.6, align 1
  ret i16 %1

SW_D:                                             ; preds = %0
  %C2 = fcmp oge double %a, %LGV
  %C7 = fcmp oeq double %a, %LGV
  store i1 %C2, ptr %A3, align 1
  store i1 %C7, ptr @G.11, align 1
  br label %BB

SW_C:                                             ; preds = %0
  %LGV5 = load i128, ptr @G.8, align 4
  %C6 = icmp sgt i128 42, %LGV5
  store i1 %C6, ptr %A3, align 1
  br label %BB

SW_C1:                                            ; preds = %0
  ret i16 42

SW_C2:                                            ; preds = %0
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
define signext i32 @fcvt_w_d_sat_sext(double %a) #0 {
start:
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV2 = load <8 x i8>, ptr @G.9, align 8
  %LGV1 = load double, ptr @G.7, align 8
  %C6 = fcmp olt double %LGV1, %a
  %LGV = load double, ptr @G.2, align 8
  %C3 = icmp ugt <8 x i8> zeroinitializer, %LGV2
  %B = fmul double %a, %LGV
  %0 = tail call i32 @llvm.fptosi.sat.i32.f64(double %a)
  %C = fcmp oge double %a, %LGV1
  store double %B, ptr @G.3, align 8
  store i1 %C, ptr poison, align 1
  store <8 x i1> %C3, ptr @G.10, align 1
  %B5 = fsub double %a, %a
  store double %B5, ptr @G.7, align 8
  store i1 %C6, ptr %A, align 1
  ret i32 %0
}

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
