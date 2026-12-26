; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+m,+zcb,+a -O2 -code-model=medium
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i64 -9223372036854775808
@G.1 = global i1 true
@G.2 = global <8 x i8> splat (i8 -1)
@G.3 = global <8 x i1> zeroinitializer
@G.4 = global i64 -9223372036854775808
@G.5 = global i128 1
@G.6 = global i64 -9223372036854775808
@G.7 = global i1 false
@G.8 = global double +qnan
@G.9 = global ptr poison
@G.10 = global i32 2147483647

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
  %A11 = alloca i1, align 1
  store i1 true, ptr %A11, align 1
  %A6 = alloca i64, align 8
  store i64 -1, ptr %A6, align 4
  %L = load i64, ptr %A6, align 4
  switch i64 %L, label %SW_D [
    i64 -3812204479470948306, label %SW_C
    i64 -4224536265290851067, label %SW_C7
    i64 -277854600924562745, label %SW_C8
  ]

BB4:                                              ; preds = %SW_C8, %SW_C7, %SW_C
  %A3 = alloca i1, align 1
  store i1 poison, ptr %A3, align 1
  %A5 = alloca ptr, align 8
  store ptr poison, ptr %A5, align 8
  %A = alloca i64, align 8
  store i64 poison, ptr %A, align 4
  %LGV1 = load i64, ptr @G.4, align 4
  %LGV = load <8 x i8>, ptr @G.2, align 8
  %G = getelementptr i1, ptr %A, i64 %LGV1
  %0 = tail call i32 @llvm.fptoui.sat.i32.f64(double %a)
  %C = fcmp oge double %a, 1.000000e+00
  %B = add i64 %LGV1, 9223372036854775807
  store i1 %C, ptr @G.1, align 1
  %C1 = icmp sge <8 x i8> %LGV, zeroinitializer
  store <8 x i1> %C1, ptr @G.3, align 1
  store i64 %B, ptr poison, align 4
  store ptr %G, ptr %A5, align 8
  br label %BB

BB:                                               ; preds = %BB4
  %LGV2 = load i64, ptr @G.6, align 4
  %C3 = fcmp one <4 x float> splat (float +inf), splat (float 4.200000e+01)
  %B3 = xor i64 %B, %LGV2
  store <4 x i1> %C3, ptr poison, align 1
  %C2 = icmp ule i64 %LGV1, 0
  store i64 %B3, ptr %A, align 4
  store i1 %C2, ptr %A3, align 1
  ret i32 %0

SW_D:                                             ; preds = %start
  %LGV9 = load i32, ptr @G.10, align 4
  ret i32 %LGV9

SW_C:                                             ; preds = %start
  %B13 = fmul double %a, +inf
  store double %B13, ptr @G.8, align 8
  br label %BB4

SW_C7:                                            ; preds = %start
  br label %BB4

SW_C8:                                            ; preds = %SW_C8, %start
  %L12 = load i1, ptr %A11, align 1
  br i1 %L12, label %BB4, label %SW_C8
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
  %A4 = alloca i1, align 1
  store i1 poison, ptr %A4, align 1
  %A3 = alloca i128, align 8
  store i128 poison, ptr %A3, align 4
  %B7 = fsub double %a, %a
  %A2 = alloca double, align 8
  store double poison, ptr %A2, align 8
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %B1 = fadd double %a, 0.000000e+00
  %LGV = load i64, ptr @G, align 4
  %1 = fptosi double %a to i8
  store double %B1, ptr %A2, align 8
  %G2 = getelementptr <2 x i64>, ptr %A3, i8 %1
  store double %B7, ptr @G.8, align 8
  store ptr %G2, ptr @G.9, align 8
  switch i64 %LGV, label %SW_D [
    i64 2674986981059533135, label %SW_C
    i64 3953965463899748503, label %SW_C1
    i64 8402098550340625063, label %SW_C2
  ]

BB:                                               ; preds = %SW_C1, %BB3, %SW_D
  %2 = phi i64 [ %LGV, %SW_C1 ], [ %L, %BB3 ], [ 1, %SW_D ]
  store i64 %2, ptr @G.4, align 4
  ret i8 %1

SW_D:                                             ; preds = %0
  %B = ashr i8 %1, %1
  store i8 %B, ptr %A, align 1
  br label %BB

SW_C:                                             ; preds = %0
  %LGV5 = load i1, ptr @G.7, align 1
  %C3 = fcmp olt double %a, %B1
  store i1 %C3, ptr %A4, align 1
  %G = getelementptr double, ptr %A4, i1 %LGV5
  switch i8 %1, label %SW_D4 [
    i8 -122, label %SW_C5
    i8 49, label %SW_C6
    i8 119, label %SW_C7
  ]

BB3:                                              ; preds = %SW_C7, %SW_C6, %SW_C5, %SW_D4
  %L = load i64, ptr %G, align 4
  store ptr %G, ptr poison, align 8
  br label %BB

SW_C1:                                            ; preds = %0
  %LGV1 = load i128, ptr @G.5, align 4
  %C = icmp sge i64 %LGV, 4294967296
  store i1 %C, ptr %A, align 1
  %B2 = sub i128 42, %LGV1
  store i128 %B2, ptr %A3, align 4
  br label %BB

SW_C2:                                            ; preds = %0
  ret i8 -1

SW_D4:                                            ; preds = %SW_C
  br label %BB3

SW_C5:                                            ; preds = %SW_C
  br label %BB3

SW_C6:                                            ; preds = %SW_C
  br label %BB3

SW_C7:                                            ; preds = %SW_C
  br label %BB3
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
