; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zcb,+zvfh,+f,+m -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i64 -9223372036854775808
@G.1 = global i1 true
@G.2 = global <8 x i8> splat (i8 -1)
@G.3 = global <8 x i1> zeroinitializer
@G.4 = global i64 -9223372036854775808
@G.5 = global i128 1
@G.6 = global i8 0
@G.7 = global float f0x7F7FFFFF
@G.8 = global i1 true
@G.9 = global i32 65536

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
define i32 @fcvt_wu_d_sat(double %a) #0 {
start:
  %A = alloca i1, align 1
  store i1 true, ptr %A, align 1
  %LGV1 = load i64, ptr @G.4, align 4
  %LGV = load <8 x i8>, ptr @G.2, align 8
  %0 = tail call i32 @llvm.fptoui.sat.i32.f64(double %a)
  %C = fcmp oge double %a, 1.000000e+00
  %B = add i64 %LGV1, 9223372036854775807
  store i1 %C, ptr @G.1, align 1
  %C1 = icmp sge <8 x i8> %LGV, zeroinitializer
  store <8 x i1> %C1, ptr @G.3, align 1
  %E = extractelement <4 x float> splat (float +inf), i32 %0
  %L = load i1, ptr %A, align 1
  store float %E, ptr @G.7, align 4
  switch i1 %L, label %SW_D [
    i1 true, label %SW_C
    i1 false, label %SW_C2
  ]

BB1:                                              ; preds = %SW_C2, %SW_C
  store i64 %B, ptr poison, align 4
  br label %BB

BB:                                               ; preds = %BB1
  %C3 = fcmp one <4 x float> splat (float +inf), splat (float 4.200000e+01)
  store <4 x i1> %C3, ptr poison, align 1
  ret i32 %0

SW_D:                                             ; preds = %start
  ret i32 -2147483648

SW_C:                                             ; preds = %start
  br label %BB1

SW_C2:                                            ; preds = %start
  %C4 = fcmp ogt double %a, %a
  store i1 %C4, ptr @G.8, align 1
  br label %BB1
}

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
  %A3 = alloca i128, align 8
  store i128 poison, ptr %A3, align 4
  %A2 = alloca double, align 8
  store double poison, ptr %A2, align 8
  %A = alloca i1, align 1
  %L = load bfloat, ptr %A, align 2
  store i1 poison, ptr %A, align 1
  %B1 = fadd double %a, 0.000000e+00
  %LGV = load i64, ptr @G, align 4
  %1 = fptosi double %a to i8
  store double %B1, ptr %A2, align 8
  switch i64 %LGV, label %SW_D [
    i64 2674986981059533135, label %SW_C
    i64 3953965463899748503, label %SW_C1
    i64 8402098550340625063, label %SW_C2
  ]

BB:                                               ; preds = %SW_C1, %SW_C, %SW_D
  %LGV2 = load i8, ptr @G.6, align 1
  %C3 = icmp ugt i8 %1, %LGV2
  store i1 %C3, ptr %A3, align 1
  ret i8 %1

SW_D:                                             ; preds = %0
  %B = ashr i8 %1, %1
  store i8 %B, ptr %A, align 1
  br label %BB

SW_C:                                             ; preds = %0
  br label %BB

SW_C1:                                            ; preds = %0
  %LGV1 = load i128, ptr @G.5, align 4
  %C = icmp sge i64 %LGV, 4294967296
  store i1 %C, ptr %A, align 1
  %B2 = sub i128 42, %LGV1
  store i128 %B2, ptr %A3, align 4
  br label %BB

SW_C2:                                            ; preds = %0
  %2 = phi bfloat [ %L, %0 ]
  %LGV3 = load i32, ptr @G.9, align 4
  switch i32 %LGV3, label %SW_D4 [
    i32 640585325, label %SW_C5
    i32 1397557493, label %SW_C6
    i32 306300775, label %SW_C7
    i32 -183974983, label %SW_C8
  ]

BB1:                                              ; preds = %SW_C8, %SW_C5, %SW_D4
  store bfloat %2, ptr %A3, align 2
  ret i8 -1

SW_D4:                                            ; preds = %SW_C2
  br label %BB1

SW_C5:                                            ; preds = %SW_C2
  br label %BB1

SW_C6:                                            ; preds = %SW_C2
  ret i8 1

SW_C7:                                            ; preds = %SW_C2
  ret i8 1

SW_C8:                                            ; preds = %SW_C2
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
