; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zcb,+zbs -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i64 -9223372036854775808
@G.1 = global i1 true
@G.2 = global <8 x i8> splat (i8 -1)
@G.3 = global <8 x i1> zeroinitializer
@G.4 = global i8 127
@G.5 = global <4 x i32> splat (i32 65536)
@G.6 = global <4 x i1> splat (i1 true)
@G.7 = global i128 0
@G.8 = global double 4.940660e-324
@G.9 = global double 1.000000e+00
@G.10 = global i32 1
@G.11 = global i32 2147483647
@G.12 = global i1 false
@G.13 = global half 6.550400e+04
@G.14 = global i8 -128
@G.15 = global i1 true
@G.16 = global i128 -1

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
  %A8 = alloca i1, align 1
  %L7 = load i128, ptr %A8, align 4
  store i1 poison, ptr %A8, align 1
  %G8 = getelementptr float, ptr %A8, i128 %L7
  %A7 = alloca i1, align 1
  store i1 false, ptr %A7, align 1
  %A6 = alloca i1, align 1
  store i1 false, ptr %A6, align 1
  %A4 = alloca i1, align 1
  store i1 true, ptr %A4, align 1
  %A9 = alloca i8, align 1
  store i8 poison, ptr %A9, align 1
  %A3 = alloca i16, align 2
  store i16 1, ptr %A3, align 2
  %A2 = alloca double, align 8
  store double poison, ptr %A2, align 8
  %A = alloca i1, align 1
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

BB:                                               ; preds = %SW_C1, %SW_C, %BB2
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
  %LGV1 = load i32, ptr @G.10, align 4
  %C4 = icmp sle i32 %LGV1, 2147483647
  %L5 = load i1, ptr %A4, align 1
  br i1 %C4, label %T4, label %F5

BB3:                                              ; preds = %F5, %T4
  br i1 %L5, label %T, label %F

BB2:                                              ; preds = %F, %T
  %C7 = fcmp ole double %a, +qnan
  %C6 = fcmp ueq double %a, %a
  store i8 %B, ptr %A, align 1
  store i1 %C6, ptr @G.12, align 1
  store i1 %C7, ptr %A8, align 1
  br label %BB

SW_C:                                             ; preds = %0
  %B2 = fsub double %a, %B1
  store double %B2, ptr %G8, align 8
  br label %BB

SW_C1:                                            ; preds = %0
  %LGV2 = load i8, ptr @G.14, align 1
  %LGV7 = load i8, ptr @G.4, align 1
  %C = icmp sge i64 %LGV, 4294967296
  store i1 %C, ptr %A, align 1
  %B8 = and i8 127, %LGV7
  store i8 %B8, ptr %A9, align 1
  %C5 = icmp ult i8 %LGV2, %1
  store i1 %C5, ptr @G.15, align 1
  br label %BB

SW_C2:                                            ; preds = %0
  %B9 = xor i128 -1, 1
  %C10 = fcmp uno double %a, 0.000000e+00
  store i128 %B9, ptr @G.7, align 4
  store i1 %C10, ptr %A7, align 1
  ret i8 -1

SW_D4:                                            ; preds = %SW_D
  br label %BB1

SW_C5:                                            ; preds = %SW_D
  br label %BB1

SW_C6:                                            ; preds = %SW_D
  br label %BB1

T:                                                ; preds = %BB3
  br label %BB2

F:                                                ; preds = %F, %BB3
  %C3 = icmp uge i16 %L, %L
  br i1 %C3, label %F, label %BB2

T4:                                               ; preds = %BB1
  br label %BB3

F5:                                               ; preds = %BB1
  %2 = phi i32 [ %LGV1, %BB1 ]
  store i32 %2, ptr @G.11, align 4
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
define signext i32 @fcvt_w_d_sat_sext(double %a) #0 {
start:
  %LGV1 = load double, ptr @G.8, align 8
  %C2 = fcmp oge double %a, %LGV1
  %A5 = alloca i1, align 1
  store i1 %C2, ptr %A5, align 1
  %L = load i1, ptr %A5, align 1
  br i1 %L, label %T3, label %F4

BB2:                                              ; preds = %BB6, %T3
  %A1 = alloca i1, align 1
  store i1 false, ptr %A1, align 1
  %G1 = getelementptr ptr, ptr %A1, i128 -170141183460469231731687303715884105728
  %L1 = load i128, ptr %G1, align 4
  %A = alloca i1, align 1
  store i1 poison, ptr %G1, align 1
  %B4 = urem i128 %L1, 0
  %C = fcmp ult double %a, f0x7FEFFFFFFFFFFFFF
  %B = ashr i1 %C, true
  %0 = tail call i32 @llvm.fptosi.sat.i32.f64(double %a)
  store i1 %C, ptr poison, align 1
  store i1 %B, ptr %A, align 1
  %C5 = fcmp ugt double %LGV1, %a
  %L2 = load i1, ptr %A1, align 1
  store i1 %C5, ptr %A5, align 1
  store i128 %B4, ptr @G.16, align 4
  br i1 %L2, label %T, label %F

BB:                                               ; preds = %F, %T
  %1 = phi half [ %LGV7, %F ], [ 6.550400e+04, %T ]
  store half %1, ptr poison, align 2
  ret i32 %0

T:                                                ; preds = %BB2
  %C4 = fcmp true double %a, %LGV1
  store i1 %C4, ptr %A5, align 1
  %C6 = fcmp ult double %LGV1, %a
  store i1 %C6, ptr @G.1, align 1
  br label %BB

F:                                                ; preds = %BB2
  %LGV7 = load half, ptr @G.13, align 2
  %G = getelementptr <2 x i64>, ptr %A1, i64 0
  %LGV = load <4 x i32>, ptr @G.5, align 16
  %C1 = icmp ule <4 x i32> splat (i32 65536), %LGV
  store <4 x i1> %C1, ptr %G, align 1
  br label %BB

T3:                                               ; preds = %start
  br label %BB2

F4:                                               ; preds = %start
  br i1 %L, label %T7, label %F8

BB6:                                              ; preds = %F8, %T7
  br label %BB2

T7:                                               ; preds = %F4
  %C3 = icmp uge i1 %C2, %C2
  store i1 %C3, ptr %A5, align 1
  br label %BB6

F8:                                               ; preds = %F4
  br label %BB6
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
