; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+m,+zcb -O0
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
@G.8 = global ptr poison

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
  %A16 = alloca i1, align 1
  store i1 true, ptr %A16, align 1
  %A14 = alloca i1, align 1
  store i1 false, ptr %A14, align 1
  %A3 = alloca i64, align 8
  store i64 4294967296, ptr %A3, align 4
  %LGV7 = load i32, ptr @G.7, align 4
  %LGV5 = load double, ptr @G.6, align 8
  %A2 = alloca double, align 8
  %L = load i64, ptr %A2, align 4
  store double poison, ptr %A2, align 8
  %L4 = load i64, ptr %A3, align 4
  switch i64 %L4, label %SW_D5 [
    i64 -3676759311651983587, label %SW_C6
    i64 -4535910349046020135, label %SW_C7
    i64 -3366432397376661515, label %SW_C8
    i64 6745051906777750381, label %SW_C9
    i64 7538130903389778867, label %SW_C10
    i64 -7159565289076275525, label %SW_C11
    i64 -3596124749830677316, label %SW_C12
    i64 -6339022942345917402, label %SW_C13
  ]

BB1:                                              ; preds = %SW_C13, %SW_C10, %SW_C9, %SW_C8, %SW_C7, %SW_D5
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %B1 = fadd double %a, 0.000000e+00
  %B8 = and i32 -2147483648, %LGV7
  %C6 = fcmp ugt double %a, %LGV5
  %LGV = load i64, ptr @G, align 4
  %1 = fptosi double %a to i8
  store double %B1, ptr %A2, align 8
  store i1 %C6, ptr @G.1, align 1
  store i32 %B8, ptr @G.7, align 4
  switch i64 %LGV, label %SW_D [
    i64 2674986981059533135, label %SW_C
    i64 3953965463899748503, label %SW_C1
    i64 8402098550340625063, label %SW_C2
  ]

BB:                                               ; preds = %SW_C1, %SW_C, %SW_D
  %C2 = fcmp ueq float 1.000000e+00, 0.000000e+00
  store i1 %C2, ptr @G.1, align 1
  %G = getelementptr i8, ptr %A14, i16 0
  store ptr %G, ptr @G.8, align 8
  ret i8 %1

SW_D:                                             ; preds = %BB1
  %B = ashr i8 %1, %1
  store i8 %B, ptr %A, align 1
  %B2 = and i8 %1, %B
  store i8 %B2, ptr %A2, align 1
  br label %BB

SW_C:                                             ; preds = %BB1
  br label %BB

SW_C1:                                            ; preds = %BB1
  %LGV3 = load float, ptr @G.4, align 4
  %C = icmp sge i64 %LGV, 4294967296
  %C4 = fcmp false float 0.000000e+00, %LGV3
  store i1 %C, ptr %A, align 1
  store i1 %C4, ptr @G.1, align 1
  %C9 = fcmp true double %a, +qnan
  store i1 %C9, ptr poison, align 1
  br label %BB

SW_C2:                                            ; preds = %BB1
  ret i8 -1

SW_D5:                                            ; preds = %SW_D5, %0
  %L15 = load i1, ptr %A14, align 1
  br i1 %L15, label %SW_D5, label %BB1

SW_C6:                                            ; preds = %0
  ret i8 0

SW_C7:                                            ; preds = %0
  %C18 = icmp sgt i64 %L, 0
  store i1 %C18, ptr %A16, align 1
  br label %BB1

SW_C8:                                            ; preds = %0
  br label %BB1

SW_C9:                                            ; preds = %0
  br label %BB1

SW_C10:                                           ; preds = %SW_C10, %0
  %L17 = load i1, ptr %A16, align 1
  br i1 %L17, label %SW_C10, label %BB1

SW_C11:                                           ; preds = %0
  ret i8 127

SW_C12:                                           ; preds = %0
  ret i8 -1

SW_C13:                                           ; preds = %0
  br label %BB1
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
