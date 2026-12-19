; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zfhmin,+zcb -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i64 -9223372036854775808
@G.1 = global i1 true
@G.2 = global i8 0
@G.3 = global double 1.000000e+00
@G.4 = global double +inf
@G.5 = global i1 false
@G.6 = global i128 170141183460469231731687303715884105727
@G.7 = global <8 x i8> splat (i8 -1)
@G.8 = global <8 x i8> splat (i8 127)
@G.9 = global half 4.200000e+01
@G.10 = global bfloat 0.000000e+00
@G.11 = global i8 0

; Function Attrs: nounwind
declare float @fcvt_s_d(double) #0

; Function Attrs: nounwind
declare double @fcvt_d_s(float) #0

; Function Attrs: nounwind
declare i32 @fcvt_w_d(double) #0

; Function Attrs: nounwind
define i32 @fcvt_w_d_sat(double %a) #0 {
start:
  %A9 = alloca i1, align 1
  store i1 poison, ptr %A9, align 1
  %LGV7 = load bfloat, ptr @G.10, align 2
  %LGV = load half, ptr @G.9, align 2
  %A3 = alloca i32, align 4
  %L2 = load <8 x i8>, ptr %A3, align 8
  %C11 = fcmp ueq double %a, 4.200000e+01
  store i32 poison, ptr %A3, align 4
  %A = alloca i64, align 8
  %L5 = load half, ptr %A, align 2
  %L1 = load i32, ptr %A, align 4
  %B5 = ashr <8 x i8> %L2, zeroinitializer
  %L = load i32, ptr %A, align 4
  store i64 poison, ptr %A, align 4
  %B2 = lshr i32 %L, %L1
  %0 = tail call i32 @llvm.fptosi.sat.i32.f64(double %a)
  %B4 = xor <4 x i32> zeroinitializer, zeroinitializer
  %C = fcmp olt half %L5, %LGV
  %B = urem i64 1, 0
  store i64 %B, ptr %A, align 4
  store i32 %B2, ptr %A3, align 4
  store <4 x i32> %B4, ptr poison, align 16
  %C8 = fcmp oge bfloat 0.000000e+00, %LGV7
  store i1 %C, ptr @G.5, align 1
  store <8 x i8> %B5, ptr @G.7, align 8
  store i1 %C8, ptr %A9, align 1
  store i1 %C11, ptr %A, align 1
  ret i32 %0
}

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
  %A20 = alloca i1, align 1
  store i1 true, ptr %A20, align 1
  %A17 = alloca i1, align 1
  store i1 false, ptr %A17, align 1
  %A5 = alloca i8, align 1
  store i8 -128, ptr %A5, align 1
  %A3 = alloca i128, align 8
  %L2 = load i16, ptr %A3, align 2
  store i128 poison, ptr %A3, align 4
  %A = alloca i1, align 1
  %L = load i128, ptr %A, align 4
  store i1 poison, ptr %A, align 1
  %LGV = load i64, ptr @G, align 4
  %1 = fptosi double %a to i8
  %B = or i128 %L, 0
  store i128 %B, ptr %A3, align 4
  switch i64 %LGV, label %SW_D [
    i64 2674986981059533135, label %SW_C
    i64 3953965463899748503, label %SW_C1
    i64 8402098550340625063, label %SW_C2
  ]

BB:                                               ; preds = %SW_C1, %SW_C, %SW_D
  ret i8 %1

SW_D:                                             ; preds = %0
  %C1 = fcmp uno double %a, %a
  store i1 %C1, ptr %A3, align 1
  br label %BB

SW_C:                                             ; preds = %0
  %LGV1 = load i128, ptr @G.6, align 4
  %C2 = icmp ult i128 %L, %LGV1
  store i1 %C2, ptr poison, align 1
  br label %BB

SW_C1:                                            ; preds = %0
  %C = icmp sge i64 %LGV, 4294967296
  store i1 %C, ptr %A, align 1
  br label %BB

SW_C2:                                            ; preds = %0
  %2 = phi i16 [ %L2, %0 ]
  %LGV4 = load i8, ptr @G.2, align 1
  %L6 = load i8, ptr %A5, align 1
  switch i8 %L6, label %SW_D7 [
    i8 60, label %SW_C8
    i8 -3, label %SW_C9
    i8 61, label %SW_C10
    i8 87, label %SW_C11
    i8 83, label %SW_C12
    i8 67, label %SW_C13
    i8 19, label %SW_C14
  ]

BB3:                                              ; preds = %SW_C13, %SW_C10, %SW_C9
  store i16 %2, ptr poison, align 2
  ret i8 -1

SW_D7:                                            ; preds = %SW_C2
  %LGV15 = load i8, ptr @G.11, align 1
  ret i8 %LGV15

SW_C8:                                            ; preds = %SW_C2
  ret i8 -1

SW_C9:                                            ; preds = %SW_C2
  br label %BB3

SW_C10:                                           ; preds = %SW_C10, %SW_C2
  %LGV16 = load i1, ptr @G.1, align 1
  %L18 = load i1, ptr %A17, align 1
  br i1 %L18, label %BB3, label %SW_C10

SW_C11:                                           ; preds = %SW_C2
  ret i8 127

SW_C12:                                           ; preds = %SW_C2
  ret i8 %L6

SW_C13:                                           ; preds = %SW_C13, %SW_C2
  %LGV19 = load i1, ptr @G.5, align 1
  %L21 = load i1, ptr %A20, align 1
  br i1 %L21, label %SW_C13, label %BB3

SW_C14:                                           ; preds = %SW_C2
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
define signext i32 @fcvt_w_d_sat_sext(double %a) #0 {
start:
  %LGV1 = load <8 x i8>, ptr @G.7, align 8
  %C5 = fcmp ugt double %a, 4.940660e-324
  %LGV2 = load double, ptr @G.3, align 8
  %0 = tail call i32 @llvm.fptosi.sat.i32.f64(double %a)
  %C = fcmp false double %a, %LGV2
  store i1 %C, ptr poison, align 1
  %B = or <8 x i8> splat (i8 -128), %LGV1
  %B4 = xor i128 18446744073709551616, 18446744073709551616
  %C6 = fcmp oge double %LGV2, %a
  store i1 %C5, ptr @G.5, align 1
  store <8 x i8> %B, ptr @G.8, align 8
  store i128 %B4, ptr poison, align 4
  store i1 %C6, ptr @G.5, align 1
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
