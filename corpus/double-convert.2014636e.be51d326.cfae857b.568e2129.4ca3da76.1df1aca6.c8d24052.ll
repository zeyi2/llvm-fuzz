; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zvfh,+zfh,+zve64d,+zvbb,+zbkb,+zfa -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i64 -9223372036854775808
@G.1 = global i1 true
@G.2 = global i8 0
@G.3 = global double 1.000000e+00
@G.4 = global double +inf
@G.5 = global i1 false
@G.6 = global double 0.000000e+00
@G.7 = global float 4.200000e+01
@G.8 = global half 1.000000e+00
@G.9 = global double 4.940660e-324
@G.10 = global i8 1
@G.11 = global i8 16
@G.12 = global i1 false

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
  %A5 = alloca i1, align 1
  store i1 false, ptr %A5, align 1
  %A11 = alloca i128, align 8
  store i128 poison, ptr %A11, align 4
  %A4 = alloca i1, align 1
  store i1 poison, ptr %A4, align 1
  %C2 = fcmp uno double %a, %a
  %LGV = load i64, ptr @G, align 4
  %A3 = alloca i128, align 8
  store i128 poison, ptr %A3, align 4
  %1 = fptosi double %a to i8
  %A2 = alloca i1, align 1
  %A = alloca i1, align 1
  store i1 %C2, ptr %A2, align 1
  store i1 poison, ptr %A, align 1
  %L = load i128, ptr %A, align 4
  %B = or i128 %L, 0
  store i128 %B, ptr %A3, align 4
  switch i64 %LGV, label %SW_D [
    i64 2674986981059533135, label %SW_C
    i64 3953965463899748503, label %SW_C1
    i64 8402098550340625063, label %SW_C2
  ]

BB:                                               ; preds = %SW_C1, %BB4, %SW_D
  %B9 = fadd double %a, 4.200000e+01
  %C15 = fcmp one double %a, %B9
  store double %B9, ptr %A4, align 8
  store i1 %C15, ptr @G.12, align 1
  ret i8 %1

SW_D:                                             ; preds = %0
  %C3 = fcmp true double %a, +inf
  store i1 %C3, ptr %A11, align 1
  br label %BB

SW_C:                                             ; preds = %0
  %L6 = load i1, ptr %A5, align 1
  br i1 %L6, label %T, label %F

BB4:                                              ; preds = %F, %T
  %LGV13 = load i8, ptr @G.10, align 1
  %LGV4 = load double, ptr @G.9, align 8
  %C6 = fcmp ord double %a, %LGV4
  %LGV2 = load half, ptr @G.8, align 2
  %C = fcmp ole half 6.550400e+04, %LGV2
  %B14 = lshr i8 %1, %LGV13
  store i1 %C, ptr %A4, align 1
  %C5 = icmp ugt i8 %1, %1
  store i1 %C5, ptr %A4, align 1
  store i1 %C6, ptr poison, align 1
  store i8 %B14, ptr @G.11, align 1
  br label %BB

SW_C1:                                            ; preds = %0
  %B7 = xor <8 x i8> zeroinitializer, splat (i8 42)
  %C4 = icmp eq i1 false, true
  store i1 %C4, ptr %A, align 1
  store <8 x i8> %B7, ptr %A4, align 8
  br label %BB

SW_C2:                                            ; preds = %0
  %B1 = fsub float f0x7F7FFFFF, 4.200000e+01
  %B10 = ashr i128 0, %B
  %C1 = fcmp uge float 4.200000e+01, 1.401300e-45
  store i1 %C1, ptr %A2, align 1
  store float %B1, ptr @G.7, align 4
  store i128 %B10, ptr %A11, align 4
  ret i8 -1

T:                                                ; preds = %T, %SW_C
  br i1 %L6, label %BB4, label %T

F:                                                ; preds = %SW_C
  br label %BB4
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
