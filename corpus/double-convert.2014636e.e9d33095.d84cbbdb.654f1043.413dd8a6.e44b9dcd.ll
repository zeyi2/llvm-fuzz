; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+m,+zcb -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i64 -9223372036854775808
@G.1 = global i1 true
@G.2 = global <8 x i8> splat (i8 -1)
@G.3 = global <8 x i1> zeroinitializer
@G.4 = global float f0x7F7FFFFF
@G.5 = global i1 true
@G.6 = global double +inf
@G.7 = global i32 65536
@G.8 = global double f0x7FEFFFFFFFFFFFFF
@G.9 = global i16 -1
@G.10 = global <2 x i64> splat (i64 -1)
@G.11 = global i128 1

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
  store i1 true, ptr %A7, align 1
  %LGV1 = load double, ptr @G.8, align 8
  %LGV7 = load i32, ptr @G.7, align 4
  %LGV5 = load double, ptr @G.6, align 8
  %A2 = alloca double, align 8
  %L = load i128, ptr %A2, align 4
  store double poison, ptr %A2, align 8
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %B1 = fadd double %a, 0.000000e+00
  %B8 = and i32 -2147483648, %LGV7
  %C6 = fcmp ugt double %a, %LGV5
  %LGV = load i64, ptr @G, align 4
  %1 = fptosi double %a to i8
  store double %B1, ptr %A2, align 8
  store i1 %C6, ptr @G.1, align 1
  %C3 = fcmp ueq double %a, %LGV1
  store i32 %B8, ptr @G.7, align 4
  store i1 %C3, ptr @G.5, align 1
  switch i64 %LGV, label %SW_D [
    i64 2674986981059533135, label %SW_C
    i64 3953965463899748503, label %SW_C1
    i64 8402098550340625063, label %SW_C2
  ]

BB:                                               ; preds = %SW_C1, %BB6, %SW_D
  %C2 = fcmp ueq float 1.000000e+00, 0.000000e+00
  store i1 %C2, ptr @G.1, align 1
  ret i8 %1

SW_D:                                             ; preds = %0
  %LGV4 = load i16, ptr @G.9, align 2
  %B = ashr i8 %1, %1
  %B5 = or i16 42, %LGV4
  %B6 = or i128 %L, %L
  store i8 %B, ptr %A, align 1
  %B2 = and i8 %1, %B
  %C5 = icmp eq i32 %LGV7, 0
  store i8 %B2, ptr %A2, align 1
  store i16 %B5, ptr %A2, align 2
  store i128 %B6, ptr @G.11, align 4
  store i1 %C5, ptr @G.5, align 1
  br label %BB

SW_C:                                             ; preds = %0
  %L8 = load i1, ptr %A7, align 1
  br i1 %L8, label %T, label %F

BB6:                                              ; preds = %F, %T
  br label %BB

SW_C1:                                            ; preds = %0
  %2 = phi i128 [ 1, %0 ]
  %LGV3 = load float, ptr @G.4, align 4
  %C = icmp sge i64 %LGV, 4294967296
  %C4 = fcmp false float 0.000000e+00, %LGV3
  store i1 %C, ptr %A, align 1
  store i1 %C4, ptr @G.1, align 1
  %C9 = fcmp true double %a, +qnan
  store i1 %C9, ptr poison, align 1
  store i128 %2, ptr %A2, align 4
  br label %BB

SW_C2:                                            ; preds = %0
  %C7 = icmp ugt i64 %LGV, %LGV
  store i1 %C7, ptr poison, align 1
  ret i8 -1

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
