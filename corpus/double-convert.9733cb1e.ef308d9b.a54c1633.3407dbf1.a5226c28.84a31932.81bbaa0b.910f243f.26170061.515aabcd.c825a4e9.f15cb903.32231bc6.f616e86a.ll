; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+f,+zicond,+zfh,+zfhmin,+xtheadba,+zbs -O2 -code-model=small
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 false
@G.1 = global <4 x i1> splat (i1 true)
@G.2 = global <4 x i32> splat (i32 -1)
@G.3 = global i32 42
@G.4 = global double 0.000000e+00
@G.5 = global i1 false
@G.6 = global i1 false
@G.7 = global i32 -2147483648
@G.8 = global double +inf
@G.9 = global <8 x i8> splat (i8 -128)
@G.10 = global i64 1
@G.11 = global i16 1
@G.12 = global i1 false
@G.13 = global i128 -170141183460469231731687303715884105728
@G.14 = global <4 x i32> splat (i32 65536)
@G.15 = global i1 true
@G.16 = global <2 x i64> zeroinitializer
@G.17 = global <4 x i32> zeroinitializer
@G.18 = global i32 0
@G.19 = global i16 256
@G.20 = global i8 -1
@G.21 = global i8 -128
@G.22 = global <8 x i8> splat (i8 16)
@G.23 = global <4 x float> splat (float f0x7F7FFFFF)
@G.24 = global <8 x i1> splat (i1 true)
@G.25 = global i128 -170141183460469231731687303715884105728
@G.26 = global i32 2147483647
@G.27 = global i1 false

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
  %A33 = alloca i1, align 1
  store i1 true, ptr %A33, align 1
  %A9 = alloca i8, align 1
  store i8 poison, ptr %A9, align 1
  %A30 = alloca i1, align 1
  store i1 poison, ptr %A30, align 1
  %A8 = alloca i1, align 1
  %L13 = load i1, ptr %A8, align 1
  store i1 true, ptr %A8, align 1
  br i1 %L13, label %T11, label %F12

BB10:                                             ; preds = %F12, %T11
  %A5 = alloca i32, align 4
  store i32 poison, ptr %A5, align 4
  %A23 = alloca i1, align 1
  store i1 true, ptr %A23, align 1
  %A7 = alloca i1, align 1
  store i1 poison, ptr %A7, align 1
  %A15 = alloca i1, align 1
  store i1 poison, ptr %A15, align 1
  %A10 = alloca i1, align 1
  store i1 false, ptr %A10, align 1
  %A2 = alloca <4 x i1>, align 1
  store <4 x i1> poison, ptr %A2, align 1
  %A6 = alloca i16, align 2
  store i16 256, ptr %A6, align 2
  %A1 = alloca i32, align 4
  store i32 poison, ptr %A1, align 4
  %LGV2 = load double, ptr @G.4, align 8
  %A = alloca <4 x i32>, align 16
  %L = load i8, ptr %A, align 1
  %C = fcmp une double %a, %LGV2
  store <4 x i32> poison, ptr %A2, align 16
  %LGV1 = load i32, ptr @G.3, align 4
  %LGV = load <4 x i32>, ptr @G.2, align 16
  %0 = tail call i32 @llvm.fptoui.sat.i32.f64(double %a)
  %I = insertelement <4 x i32> %LGV, i32 %LGV1, i1 false
  store <4 x i32> %I, ptr %A, align 16
  store i1 %C, ptr @G.5, align 1
  switch i8 %L, label %SW_D [
    i8 -73, label %SW_C
    i8 50, label %SW_C3
    i8 71, label %SW_C4
    i8 118, label %SW_C5
    i8 -69, label %SW_C6
    i8 29, label %SW_C7
    i8 55, label %SW_C8
    i8 30, label %SW_C9
  ]

BB:                                               ; preds = %BB2, %BB4, %SW_C4, %SW_C3, %BB5, %SW_D
  %1 = phi <4 x i32> [ zeroinitializer, %BB2 ], [ %LGV, %BB4 ], [ splat (i32 1), %SW_C4 ], [ splat (i32 42), %SW_C3 ], [ %LGV, %BB5 ], [ splat (i32 -1), %SW_D ]
  store <4 x i32> %1, ptr @G.17, align 16
  %C7 = fcmp ugt double %a, %LGV2
  store i1 %C7, ptr %A7, align 1
  ret i32 %0

SW_D:                                             ; preds = %BB10
  %C3 = fcmp false double %a, %LGV2
  store i1 %C3, ptr @G.6, align 1
  %I1 = insertelement <8 x i8> zeroinitializer, i8 %L, i32 1
  store i1 %C3, ptr @G.15, align 1
  store <8 x i8> %I1, ptr @G.22, align 8
  br label %BB

SW_C:                                             ; preds = %BB10
  %L7 = load i16, ptr %A6, align 2
  store i16 %L7, ptr @G.19, align 2
  switch i16 %L7, label %SW_D8 [
    i16 10452, label %SW_C10
  ]

BB5:                                              ; preds = %BB1
  br label %BB

SW_C3:                                            ; preds = %SW_C3, %BB10
  %LGV10 = load i1, ptr @G.6, align 1
  %B = shl i32 %LGV1, 42
  store i32 %B, ptr %A1, align 4
  br i1 %LGV10, label %SW_C3, label %BB

SW_C4:                                            ; preds = %BB10
  br label %BB

SW_C5:                                            ; preds = %BB10
  %LGV11 = load i32, ptr @G.18, align 4
  store i32 %LGV11, ptr %A5, align 4
  switch i32 %LGV11, label %SW_D12 [
    i32 -637726224, label %SW_C18
    i32 -608985386, label %SW_C19
    i32 1750926745, label %SW_C20
    i32 1952821646, label %SW_C21
    i32 1180934287, label %SW_C22
  ]

BB8:                                              ; preds = %SW_C22, %SW_C19, %SW_C18, %SW_D12
  %LGV5 = load i128, ptr @G.25, align 4
  %LGV4 = load <8 x i8>, ptr @G.22, align 8
  %E = extractelement <8 x i8> %LGV4, i1 %L13
  switch i128 %LGV5, label %SW_D6 [
    i128 8952622202189030261, label %SW_C26
    i128 10163134781233397606, label %SW_C27
    i128 2404222086581694447, label %SW_C28
    i128 14725570548903293699, label %SW_C29
    i128 7571907726539554326, label %SW_C30
    i128 14028536403601100078, label %SW_C31
  ]

BB4:                                              ; preds = %SW_C31, %SW_C30, %SW_C29, %SW_C27, %SW_C26, %SW_D6
  store i8 %E, ptr %A9, align 1
  br label %BB

SW_C6:                                            ; preds = %BB2, %BB10
  %C9 = fcmp one double %a, f0x7FEFFFFFFFFFFFFF
  %B16 = srem i64 9223372036854775807, -1
  store i64 %B16, ptr poison, align 4
  br i1 %C9, label %T3, label %F4

BB2:                                              ; preds = %F4
  br i1 %C9, label %BB, label %SW_C6

SW_C7:                                            ; preds = %BB10
  %LGV3 = load i16, ptr @G.11, align 2
  %C4 = icmp slt i16 1, %LGV3
  store i1 %C4, ptr %A1, align 1
  ret i32 %0

SW_C8:                                            ; preds = %BB10
  %LGV12 = load i32, ptr @G.7, align 4
  %C11 = icmp ult i32 %LGV12, %0
  store i1 %C11, ptr %A6, align 1
  ret i32 %LGV12

SW_C9:                                            ; preds = %BB10
  ret i32 %0

SW_D8:                                            ; preds = %SW_C
  %LGV9 = load i1, ptr @G.6, align 1
  %C2 = icmp uge i1 %LGV9, true
  %L11 = load i1, ptr %A10, align 1
  store i1 %C2, ptr poison, align 1
  br i1 %L11, label %T7, label %F8

BB6:                                              ; preds = %F8, %T7
  %C5 = icmp ugt i16 %L7, -1
  %LGV22 = load <4 x i32>, ptr @G.14, align 16
  %B23 = mul <4 x i32> %LGV22, %LGV
  store <4 x i32> %B23, ptr @G.14, align 16
  store i1 %C5, ptr %A2, align 1
  store <4 x i32> %LGV22, ptr %A5, align 16
  switch i32 %LGV1, label %SW_D2 [
    i32 -1511306095, label %SW_C11
    i32 1535392864, label %SW_C12
    i32 -808852141, label %SW_C13
    i32 430897025, label %SW_C14
    i32 1292181252, label %SW_C15
    i32 1602174823, label %SW_C16
    i32 -1816059589, label %SW_C17
  ]

BB1:                                              ; preds = %BB14, %SW_C16, %SW_C14, %SW_C13, %SW_C12, %BB18
  %B4 = shl i1 %L11, %C5
  store i1 %B4, ptr @G, align 1
  br label %BB5

SW_C10:                                           ; preds = %SW_C
  %C19 = fcmp olt double %a, %a
  store i1 %C19, ptr @G.12, align 1
  store i1 %C19, ptr @G, align 1
  ret i32 %LGV1

SW_D2:                                            ; preds = %BB18, %BB6
  %C20 = icmp eq <8 x i8> splat (i8 16), splat (i8 42)
  %B14 = udiv i1 %C5, %LGV9
  store i1 %B14, ptr %A15, align 1
  store <8 x i1> %C20, ptr @G.24, align 1
  br i1 %C, label %T, label %F

BB18:                                             ; preds = %T
  %LGV13 = load <2 x i64>, ptr @G.16, align 16
  %LGV20 = load i128, ptr @G.13, align 4
  %B15 = sub <2 x i64> zeroinitializer, %LGV13
  %C21 = icmp sge i128 42, %LGV20
  store i1 %C21, ptr %A6, align 1
  store <2 x i64> %B15, ptr @G.16, align 16
  br i1 %C, label %SW_D2, label %BB1

SW_C11:                                           ; preds = %BB6
  ret i32 42

SW_C12:                                           ; preds = %BB6
  %B18 = add <8 x i8> splat (i8 -1), zeroinitializer
  store <8 x i8> %B18, ptr @G.22, align 8
  br label %BB1

SW_C13:                                           ; preds = %BB6
  %B17 = xor <2 x i64> zeroinitializer, splat (i64 42)
  store <2 x i64> %B17, ptr %A7, align 16
  br label %BB1

SW_C14:                                           ; preds = %BB6
  %C1 = fcmp ugt <4 x float> splat (float +qnan), splat (float +qnan)
  store <4 x i1> %C1, ptr %A2, align 1
  store <4 x i1> %C1, ptr poison, align 1
  br label %BB1

SW_C15:                                           ; preds = %BB6
  ret i32 42

SW_C16:                                           ; preds = %BB6
  %LGV17 = load <4 x float>, ptr @G.23, align 16
  %C18 = fcmp true <4 x float> splat (float 4.200000e+01), %LGV17
  store <4 x i1> %C18, ptr @G.1, align 1
  br label %BB1

SW_C17:                                           ; preds = %BB6
  %LGV15 = load i8, ptr @G.21, align 1
  switch i8 %LGV15, label %SW_D16 [
    i8 68, label %SW_C23
    i8 72, label %SW_C24
    i8 32, label %SW_C25
  ]

BB14:                                             ; preds = %SW_C25, %SW_C24, %SW_C23, %SW_D16
  br label %BB1

T:                                                ; preds = %SW_D2
  %C6 = fcmp oeq double %a, %LGV2
  store i1 %C6, ptr %A7, align 1
  store i1 %C6, ptr %A5, align 1
  br label %BB18

F:                                                ; preds = %SW_D2
  ret i32 42

T7:                                               ; preds = %SW_D8
  br label %BB6

F8:                                               ; preds = %SW_D8
  %B8 = lshr i16 %L7, %L7
  store i16 %B8, ptr %A7, align 2
  %C29 = icmp sgt i16 %L7, %B8
  store i1 %C29, ptr %A30, align 1
  br label %BB6

SW_D12:                                           ; preds = %SW_C5
  br label %BB8

SW_C18:                                           ; preds = %SW_C5
  br label %BB8

SW_C19:                                           ; preds = %SW_C19, %SW_C5
  %L24 = load i1, ptr %A23, align 1
  store i1 %L24, ptr @G.5, align 1
  br i1 %L24, label %SW_C19, label %BB8

SW_C20:                                           ; preds = %SW_C5
  %L9 = load i1, ptr %A8, align 1
  br i1 %L9, label %T4, label %F5

BB3:                                              ; preds = %T4
  ret i32 %0

SW_C21:                                           ; preds = %SW_C5
  %B2 = xor i32 0, %0
  ret i32 %B2

SW_C22:                                           ; preds = %SW_C5
  %C8 = icmp slt i32 %LGV11, 2147483647
  store i1 %C8, ptr @G.27, align 1
  br label %BB8

T3:                                               ; preds = %SW_C6
  ret i32 %LGV1

F4:                                               ; preds = %SW_C6
  br label %BB2

T4:                                               ; preds = %SW_C20
  br label %BB3

F5:                                               ; preds = %SW_C20
  ret i32 %LGV11

T11:                                              ; preds = %T11, %start
  br i1 %L13, label %BB10, label %T11

F12:                                              ; preds = %start
  br label %BB10

SW_D16:                                           ; preds = %SW_C17
  br label %BB14

SW_C23:                                           ; preds = %SW_C23, %SW_C17
  br i1 %C, label %SW_C23, label %BB14

SW_C24:                                           ; preds = %SW_C24, %SW_C17
  br i1 %L11, label %SW_C24, label %BB14

SW_C25:                                           ; preds = %SW_C17
  %C27 = fcmp one double %a, %LGV2
  store i1 %C27, ptr %A5, align 1
  br label %BB14

SW_D6:                                            ; preds = %BB8
  br label %BB4

SW_C26:                                           ; preds = %SW_C26, %BB8
  br i1 %C, label %BB4, label %SW_C26

SW_C27:                                           ; preds = %SW_C27, %BB8
  br i1 %L13, label %BB4, label %SW_C27

SW_C28:                                           ; preds = %BB8
  %LGV32 = load i32, ptr @G.26, align 4
  ret i32 %LGV32

SW_C29:                                           ; preds = %SW_C29, %BB8
  %L34 = load i1, ptr %A33, align 1
  br i1 %L34, label %SW_C29, label %BB4

SW_C30:                                           ; preds = %BB8
  br label %BB4

SW_C31:                                           ; preds = %BB8
  br label %BB4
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
declare signext i8 @fcvt_w_s_i8(double) #0

; Function Attrs: nounwind
declare signext i8 @fcvt_w_s_sat_i8(double) #0

; Function Attrs: nounwind
define zeroext i8 @fcvt_wu_s_i8(double %a) #0 {
  %A10 = alloca i1, align 1
  store i1 true, ptr %A10, align 1
  %C4 = icmp sgt i1 true, true
  %A4 = alloca i1, align 1
  store i1 true, ptr %A4, align 1
  %L5 = load i1, ptr %A4, align 1
  store i1 %C4, ptr %A4, align 1
  br i1 %L5, label %T2, label %F3

BB1:                                              ; preds = %F3, %T2
  %C6 = icmp sgt i1 true, false
  %A2 = alloca ptr, align 8
  store ptr poison, ptr %A2, align 8
  %A5 = alloca i1, align 1
  %L9 = load i1, ptr %A5, align 1
  %L7 = load double, ptr %A5, align 8
  br i1 %L9, label %T7, label %F8

BB6:                                              ; preds = %F8, %T7
  %C8 = fcmp uno double %a, %L7
  store i1 poison, ptr %A5, align 1
  %C1 = icmp uge i1 %L5, %C8
  %A3 = alloca i1, align 1
  %L1 = load double, ptr %A3, align 8
  store i1 poison, ptr %A3, align 1
  %G = getelementptr ptr, ptr %A5, i64 -1
  %A = alloca i1, align 1
  store i1 false, ptr %A, align 1
  %C = fcmp true double %a, 4.940660e-324
  %C3 = fcmp ole double %a, %L1
  store i1 %C3, ptr poison, align 1
  store i1 %C8, ptr %G, align 1
  store i1 %C1, ptr %A4, align 1
  br i1 %C, label %T, label %F

BB:                                               ; preds = %F, %T
  %B = fdiv double %a, %a
  store i1 %C, ptr %G, align 1
  store double %B, ptr @G.8, align 8
  %B6 = fdiv double %a, +inf
  %C5 = fcmp oge double %B, %B
  %1 = fptoui double %B6 to i8
  store i1 %C5, ptr %A3, align 1
  ret i8 %1

T:                                                ; preds = %T, %BB6
  %L = load i1, ptr %A, align 1
  %B4 = shl i1 %L, %L
  %B1 = or i1 %L, %C
  store i1 %B4, ptr %A5, align 1
  br i1 %B1, label %T, label %BB

F:                                                ; preds = %BB6
  %B2 = srem <4 x i32> zeroinitializer, splat (i32 42)
  %B5 = or i1 %C, %C3
  store <4 x i32> %B2, ptr poison, align 16
  %E = extractelement <8 x i8> splat (i8 -128), i1 %B5
  store i1 %B5, ptr @G, align 1
  %G1 = getelementptr double, ptr %A3, i1 %B5
  store ptr %G1, ptr %A2, align 8
  store i8 %E, ptr @G.20, align 1
  br label %BB

T2:                                               ; preds = %0
  br label %BB1

F3:                                               ; preds = %0
  br label %BB1

T7:                                               ; preds = %BB1
  store i1 %C6, ptr @G, align 1
  br label %BB6

F8:                                               ; preds = %F8, %BB1
  %L11 = load i1, ptr %A10, align 1
  br i1 %L11, label %BB6, label %F8
}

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
