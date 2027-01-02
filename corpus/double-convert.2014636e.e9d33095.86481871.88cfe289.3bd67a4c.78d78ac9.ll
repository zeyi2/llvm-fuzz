; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zvfh,+zbs,+zfa -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i64 -9223372036854775808
@G.1 = global i1 true
@G.2 = global <8 x i8> splat (i8 -1)
@G.3 = global <8 x i1> zeroinitializer
@G.4 = global i8 127
@G.5 = global <4 x i32> splat (i32 65536)
@G.6 = global <4 x i1> splat (i1 true)
@G.7 = global i8 0
@G.8 = global i16 42
@G.9 = global i16 -1
@G.10 = global <4 x i32> splat (i32 -2147483648)
@G.11 = global i1 true
@G.12 = global double 0.000000e+00
@G.13 = global i1 false
@G.14 = global ptr poison
@G.15 = global <2 x i64> zeroinitializer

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
  %LGV1 = load double, ptr @G.12, align 8
  %A4 = alloca i1, align 1
  store i1 false, ptr %A4, align 1
  %A6 = alloca i1, align 1
  store i1 poison, ptr %A6, align 1
  %A9 = alloca i8, align 1
  store i8 poison, ptr %A9, align 1
  %A3 = alloca i16, align 2
  store i16 1, ptr %A3, align 2
  %A2 = alloca double, align 8
  store double poison, ptr %A2, align 8
  %A = alloca i1, align 1
  %C2 = fcmp uge double %a, %LGV1
  store i1 poison, ptr %A, align 1
  %B1 = fadd double %a, 0.000000e+00
  %LGV = load i64, ptr @G, align 4
  %1 = fptosi double %a to i8
  store double %B1, ptr %A2, align 8
  store i1 %C2, ptr @G.13, align 1
  switch i64 %LGV, label %SW_D [
    i64 2674986981059533135, label %SW_C
    i64 3953965463899748503, label %SW_C1
    i64 8402098550340625063, label %SW_C2
  ]

BB:                                               ; preds = %SW_C1, %SW_C, %BB1
  %G = getelementptr double, ptr %A2, i64 -1
  store ptr %G, ptr %A3, align 8
  ret i8 %1

SW_D:                                             ; preds = %0
  %B = ashr i8 %1, %1
  %L = load i16, ptr %A3, align 2
  switch i16 %L, label %SW_D4 [
    i16 11737, label %SW_C5
    i16 12212, label %SW_C6
  ]

BB1:                                              ; preds = %SW_C6, %SW_C5, %SW_D4
  store i8 %B, ptr %A, align 1
  %G4 = getelementptr double, ptr %A4, i1 true
  store ptr %G4, ptr @G.14, align 8
  br label %BB

SW_C:                                             ; preds = %0
  br label %BB

SW_C1:                                            ; preds = %0
  %LGV7 = load i8, ptr @G.4, align 1
  %C = icmp sge i64 %LGV, 4294967296
  store i1 %C, ptr %A, align 1
  %B8 = and i8 127, %LGV7
  store i8 %B8, ptr %A9, align 1
  %C4 = icmp sle i1 %C, %C
  store i1 %C4, ptr @G.1, align 1
  br label %BB

SW_C2:                                            ; preds = %0
  %L5 = load i1, ptr %A4, align 1
  br i1 %L5, label %T, label %F

BB2:                                              ; preds = %F, %T
  ret i8 -1

SW_D4:                                            ; preds = %SW_D
  %LGV5 = load <2 x i64>, ptr @G.15, align 16
  %B6 = sdiv <2 x i64> zeroinitializer, %LGV5
  store <2 x i64> %B6, ptr @G.15, align 16
  br label %BB1

SW_C5:                                            ; preds = %SW_D
  %C1 = icmp eq i8 %B, 0
  store i1 %C1, ptr %A9, align 1
  %C5 = fcmp uge double %a, f0x7FEFFFFFFFFFFFFF
  store i1 %C5, ptr %A6, align 1
  br label %BB1

SW_C6:                                            ; preds = %SW_D
  %B2 = udiv i1 true, true
  store i1 %B2, ptr %A9, align 1
  br label %BB1

T:                                                ; preds = %SW_C2
  br label %BB2

F:                                                ; preds = %SW_C2
  br label %BB2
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
define signext i32 @fcvt_w_d_sat_sext(double %a) #0 {
start:
  %LGV2 = load i8, ptr @G.7, align 1
  %C6 = fcmp uge double %a, 1.000000e+00
  %A3 = alloca i1, align 1
  store i1 poison, ptr %A3, align 1
  %A1 = alloca i1, align 1
  store i1 false, ptr %A1, align 1
  %A = alloca i1, align 1
  %L = load i8, ptr %A, align 1
  %B4 = and i8 %LGV2, %L
  %G = getelementptr ptr, ptr %A3, i8 %LGV2
  store i1 poison, ptr %A, align 1
  %C = fcmp ult double %a, f0x7FEFFFFFFFFFFFFF
  %B = ashr i1 %C, true
  %0 = tail call i32 @llvm.fptosi.sat.i32.f64(double %a)
  store i1 %C, ptr poison, align 1
  store i1 %B, ptr %A, align 1
  %L2 = load i1, ptr %A1, align 1
  store i8 %B4, ptr %G, align 1
  br i1 %L2, label %T, label %F

BB:                                               ; preds = %BB9, %T
  %C2 = icmp sle i32 %0, %0
  %LGV4 = load i16, ptr @G.9, align 2
  store i1 %C2, ptr %A3, align 1
  %LGV3 = load i16, ptr @G.8, align 2
  %C5 = icmp ugt i16 %LGV3, %LGV4
  store i1 %C5, ptr @G.1, align 1
  ret i32 %0

T:                                                ; preds = %start
  %LGV7 = load <4 x i32>, ptr @G.10, align 16
  %B8 = lshr <4 x i32> splat (i32 2147483647), %LGV7
  store <4 x i32> %B8, ptr poison, align 16
  br label %BB

F:                                                ; preds = %start
  %LGV12 = load i1, ptr @G.11, align 1
  br i1 %LGV12, label %T10, label %F11

BB9:                                              ; preds = %T10
  %LGV = load <4 x i32>, ptr %G, align 16
  %C1 = icmp ule <4 x i32> splat (i32 65536), %LGV
  store <4 x i1> %C1, ptr @G.6, align 1
  br label %BB

T10:                                              ; preds = %F
  br label %BB9

F11:                                              ; preds = %F
  %C3 = icmp slt i1 %C6, %LGV12
  store i1 %C3, ptr poison, align 1
  ret i32 65536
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
