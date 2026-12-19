; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zcb,+zvkb,+zve32x -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i64 -9223372036854775808
@G.1 = global i1 true
@G.2 = global <8 x i8> splat (i8 -1)
@G.3 = global <8 x i1> zeroinitializer
@G.4 = global i8 127
@G.5 = global <4 x i32> splat (i32 65536)
@G.6 = global <4 x i1> splat (i1 true)
@G.7 = global i32 -1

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
  %A12 = alloca i1, align 1
  store i1 true, ptr %A12, align 1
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

BB1:                                              ; preds = %SW_C6, %BB2, %SW_D4
  store i8 %B, ptr %A, align 1
  br label %BB

SW_C:                                             ; preds = %0
  br label %BB

SW_C1:                                            ; preds = %0
  %LGV7 = load i8, ptr @G.4, align 1
  %C = icmp sge i64 %LGV, 4294967296
  store i1 %C, ptr %A, align 1
  %B8 = and i8 127, %LGV7
  store i8 %B8, ptr %A9, align 1
  br label %BB

SW_C2:                                            ; preds = %0
  ret i8 -1

SW_D4:                                            ; preds = %SW_D
  br label %BB1

SW_C5:                                            ; preds = %SW_D
  %LGV8 = load i32, ptr @G.7, align 4
  switch i32 %LGV8, label %SW_D9 [
    i32 -898077709, label %SW_C10
    i32 1778350351, label %SW_C11
  ]

BB6:                                              ; preds = %SW_C11, %SW_C10, %SW_D9
  switch i8 %B, label %SW_D3 [
    i8 -96, label %SW_C4
  ]

BB2:                                              ; preds = %SW_C4, %SW_D3
  br label %BB1

SW_C6:                                            ; preds = %SW_D
  br label %BB1

SW_D3:                                            ; preds = %BB6
  %C5 = fcmp ule double %a, %B1
  store i1 %C5, ptr %A9, align 1
  br label %BB2

SW_C4:                                            ; preds = %BB6
  br label %BB2

SW_D9:                                            ; preds = %SW_C5
  br label %BB6

SW_C10:                                           ; preds = %SW_C5
  br label %BB6

SW_C11:                                           ; preds = %SW_C11, %SW_C5
  %L13 = load i1, ptr %A12, align 1
  br i1 %L13, label %SW_C11, label %BB6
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
  %A10 = alloca i1, align 1
  store i1 poison, ptr %A10, align 1
  %A7 = alloca i1, align 1
  store i1 false, ptr %A7, align 1
  %A6 = alloca i1, align 1
  store i1 false, ptr %A6, align 1
  %A1 = alloca i1, align 1
  store i1 false, ptr %A1, align 1
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %C = fcmp ult double %a, f0x7FEFFFFFFFFFFFFF
  %B = ashr i1 %C, true
  %0 = tail call i32 @llvm.fptosi.sat.i32.f64(double %a)
  store i1 %C, ptr poison, align 1
  store i1 %B, ptr %A, align 1
  %L2 = load i1, ptr %A1, align 1
  br i1 %L2, label %T, label %F

BB:                                               ; preds = %F, %BB3
  ret i32 %0

T:                                                ; preds = %start
  %L = load i1, ptr %A6, align 1
  br i1 %L, label %T4, label %F5

BB3:                                              ; preds = %F5, %T4
  %C2 = fcmp one double %a, 1.000000e+00
  store i1 %C2, ptr %A1, align 1
  br label %BB

F:                                                ; preds = %start
  %LGV = load <4 x i32>, ptr @G.5, align 16
  %C1 = icmp ule <4 x i32> splat (i32 65536), %LGV
  %C9 = fcmp oeq double %a, %a
  store <4 x i1> %C1, ptr @G.6, align 1
  store i1 %C9, ptr %A10, align 1
  %C11 = fcmp ugt double %a, %a
  store i1 %C11, ptr @G.1, align 1
  br label %BB

T4:                                               ; preds = %T4, %T
  %L8 = load i1, ptr %A7, align 1
  br i1 %L8, label %BB3, label %T4

F5:                                               ; preds = %T
  br label %BB3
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
