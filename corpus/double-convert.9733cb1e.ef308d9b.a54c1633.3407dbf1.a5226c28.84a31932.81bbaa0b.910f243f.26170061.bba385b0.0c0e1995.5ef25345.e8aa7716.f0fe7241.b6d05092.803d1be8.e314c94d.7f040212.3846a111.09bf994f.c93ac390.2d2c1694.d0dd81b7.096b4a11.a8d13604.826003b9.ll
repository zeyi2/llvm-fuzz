; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+f,+zfh,+zbkb,+xtheadba,+zbb,+zfa,+zvfh,+zba,+zvbb -O1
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
@G.20 = global float +qnan
@G.21 = global i1 false
@G.22 = global i1 true
@G.23 = global <8 x i8> splat (i8 -128)
@G.24 = global i8 16
@G.25 = global double f0x7FEFFFFFFFFFFFFF
@G.26 = global i128 0
@G.27 = global i1 false
@G.28 = global ptr poison
@G.29 = global <2 x i64> splat (i64 9223372036854775807)
@G.30 = global bfloat 1.000000e+00
@G.31 = global double 4.940660e-324
@G.32 = global ptr poison
@G.33 = global double f0x7FEFFFFFFFFFFFFF
@G.34 = global i1 true
@G.35 = global i32 42
@G.36 = global double 4.200000e+01
@G.37 = global i16 42
@G.38 = global half 1.000000e+00
@G.39 = global i64 4294967296
@G.40 = global i8 -1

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
  %A49 = alloca <4 x i1>, align 1
  store <4 x i1> poison, ptr %A49, align 1
  %A42 = alloca i16, align 2
  store i16 0, ptr %A42, align 2
  %A26 = alloca i32, align 4
  store i32 poison, ptr %A26, align 4
  %A21 = alloca i1, align 1
  store i1 poison, ptr %A21, align 1
  %A38 = alloca i1, align 1
  store i1 false, ptr %A38, align 1
  %A20 = alloca i8, align 1
  store i8 16, ptr %A20, align 1
  %A39 = alloca i1, align 1
  store i1 poison, ptr %A39, align 1
  %A35 = alloca i1, align 1
  store i1 true, ptr %A35, align 1
  %A14 = alloca i128, align 8
  store i128 42, ptr %A14, align 4
  %A19 = alloca i1, align 1
  store i1 false, ptr %A19, align 1
  %A4 = alloca i1, align 1
  store i1 poison, ptr %A4, align 1
  %A28 = alloca i1, align 1
  store i1 true, ptr %A28, align 1
  %A18 = alloca i16, align 2
  store i16 1, ptr %A18, align 2
  %A3 = alloca double, align 8
  store double poison, ptr %A3, align 8
  %A24 = alloca i1, align 1
  store i1 poison, ptr %A24, align 1
  %A16 = alloca i1, align 1
  store i1 true, ptr %A16, align 1
  %A9 = alloca ptr, align 8
  store ptr poison, ptr %A9, align 8
  %A17 = alloca <4 x i32>, align 16
  store <4 x i32> poison, ptr %A17, align 16
  %A11 = alloca i1, align 1
  store i1 false, ptr %A11, align 1
  %A25 = alloca i1, align 1
  store i1 true, ptr %A25, align 1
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

BB:                                               ; preds = %SW_C6, %BB8, %BB14, %SW_C3, %BB2, %BB3
  %1 = phi <4 x i32> [ zeroinitializer, %SW_C6 ], [ %LGV, %BB8 ], [ splat (i32 1), %BB14 ], [ splat (i32 42), %SW_C3 ], [ %LGV, %BB2 ], [ splat (i32 -1), %BB3 ]
  store <4 x i32> %1, ptr @G.17, align 16
  %C7 = fcmp ugt double %a, %LGV2
  store i1 %C7, ptr %A7, align 1
  ret i32 %0

SW_D:                                             ; preds = %start
  %B6 = fsub double %a, %a
  %C3 = fcmp false double %a, %LGV2
  %C13 = icmp slt i1 %C3, %C3
  store i1 %C3, ptr @G.6, align 1
  store i1 %C3, ptr @G.15, align 1
  store i1 %C13, ptr %A11, align 1
  store double %B6, ptr @G.4, align 8
  %C15 = fcmp ole double %a, +inf
  store i1 %C15, ptr %A21, align 1
  switch i1 %C3, label %SW_D4 [
    i1 true, label %SW_C25
  ]

BB3:                                              ; preds = %BB12, %SW_D4
  br label %BB

SW_C:                                             ; preds = %start
  %LGV40 = load double, ptr @G.36, align 8
  %B41 = fmul double %a, %LGV40
  %L7 = load i16, ptr %A6, align 2
  store i16 %L7, ptr @G.19, align 2
  %E = extractelement <4 x i32> %I, i8 %L
  %G51 = getelementptr double, ptr %A23, i1 false
  store i32 %E, ptr @G.7, align 4
  store double %B41, ptr %A39, align 8
  store ptr %G51, ptr @G.32, align 8
  switch i16 %L7, label %SW_D8 [
    i16 10452, label %SW_C10
  ]

BB5:                                              ; preds = %BB1, %BB5
  br i1 %C5, label %BB5, label %BB10

BB10:                                             ; preds = %BB5
  switch i32 %0, label %SW_D3 [
    i32 1671657227, label %SW_C23
    i32 -1756904535, label %SW_C24
  ]

BB2:                                              ; preds = %BB7, %SW_D3
  br label %BB

SW_C3:                                            ; preds = %SW_C3, %start
  %LGV10 = load i1, ptr @G.6, align 1
  %B = shl i32 %LGV1, 42
  store i32 %B, ptr %A1, align 4
  store i32 %B, ptr @G.7, align 4
  br i1 %LGV10, label %SW_C3, label %BB

SW_C4:                                            ; preds = %start
  %L21 = load i8, ptr %A20, align 1
  switch i8 %L21, label %SW_D22 [
    i8 -120, label %SW_C34
    i8 115, label %SW_C35
    i8 14, label %SW_C36
  ]

BB14:                                             ; preds = %SW_C36, %SW_C35, %SW_C34, %SW_D22
  %G6 = getelementptr double, ptr %A25, i32 %0
  store ptr %G6, ptr %A4, align 8
  br label %BB

SW_C5:                                            ; preds = %start
  %2 = phi i32 [ 65536, %start ]
  %LGV11 = load i32, ptr @G.18, align 4
  switch i32 %LGV11, label %SW_D17 [
    i32 -1803825183, label %SW_C37
  ]

BB15:                                             ; preds = %SW_C37, %SW_D17
  store i32 %LGV11, ptr %A5, align 4
  store i32 %2, ptr %A4, align 4
  switch i32 %LGV11, label %SW_D12 [
    i32 -637726224, label %SW_C18
    i32 -608985386, label %SW_C19
    i32 1750926745, label %SW_C20
    i32 1952821646, label %SW_C21
    i32 1180934287, label %SW_C22
  ]

BB8:                                              ; preds = %SW_C22, %SW_C19, %SW_C18, %SW_D12
  %C20 = fcmp ole double %a, %a
  store i1 %C20, ptr poison, align 1
  br label %BB

SW_C6:                                            ; preds = %SW_C6, %start
  %C9 = fcmp one double %a, f0x7FEFFFFFFFFFFFFF
  br i1 %C9, label %BB, label %SW_C6

SW_C7:                                            ; preds = %start
  %LGV3 = load i16, ptr @G.11, align 2
  %L19 = load i16, ptr %A18, align 2
  store i16 %LGV3, ptr poison, align 2
  switch i16 %L19, label %SW_D20 [
    i16 2918, label %SW_C26
    i16 4859, label %SW_C27
  ]

BB11:                                             ; preds = %BB40, %SW_C26, %SW_D20
  %C4 = icmp slt i16 1, %LGV3
  store i1 %C4, ptr %A1, align 1
  ret i32 %0

SW_C8:                                            ; preds = %start
  %LGV12 = load i32, ptr @G.7, align 4
  %C11 = icmp ult i32 %LGV12, %0
  store i1 %C11, ptr %A6, align 1
  ret i32 %LGV12

SW_C9:                                            ; preds = %start
  ret i32 %0

SW_D8:                                            ; preds = %SW_C
  %LGV9 = load i1, ptr @G.6, align 1
  %C2 = icmp uge i1 %LGV9, true
  %B2 = fsub double %LGV2, %LGV2
  %L11 = load i1, ptr %A10, align 1
  store i1 %C2, ptr poison, align 1
  store double %B2, ptr @G.33, align 8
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

BB1:                                              ; preds = %SW_C17, %SW_C16, %SW_C14, %SW_C13, %BB16, %BB18
  %B4 = shl i1 %L11, %C5
  store i1 %B4, ptr @G, align 1
  br label %BB5

SW_C10:                                           ; preds = %SW_C
  %C19 = fcmp olt double %a, %a
  store i1 %C19, ptr @G.12, align 1
  store i1 %C19, ptr @G, align 1
  store i1 %C19, ptr @G.22, align 1
  ret i32 %LGV1

SW_D2:                                            ; preds = %BB18, %BB6
  %B14 = udiv i1 %C5, %LGV9
  store i1 %B14, ptr %A15, align 1
  br i1 %C, label %T, label %F

BB18:                                             ; preds = %T
  %LGV4 = load <8 x i8>, ptr @G.23, align 8
  %LGV13 = load <2 x i64>, ptr @G.16, align 16
  %LGV20 = load i128, ptr @G.13, align 4
  %B15 = sub <2 x i64> zeroinitializer, %LGV13
  %C21 = icmp sge i128 42, %LGV20
  store i1 %C21, ptr %A6, align 1
  %B5 = shl <8 x i8> splat (i8 -1), %LGV4
  store <2 x i64> %B15, ptr @G.16, align 16
  store <8 x i8> %B5, ptr %A9, align 8
  store <2 x i64> %B15, ptr @G.29, align 16
  br i1 %C, label %SW_D2, label %BB1

SW_C11:                                           ; preds = %BB6
  ret i32 42

SW_C12:                                           ; preds = %BB6
  %B1 = fadd double %a, %LGV2
  switch i8 %L, label %SW_D18 [
    i8 -65, label %SW_C38
    i8 69, label %SW_C39
  ]

BB16:                                             ; preds = %SW_C39, %SW_C38, %SW_D18
  store double %B1, ptr %A3, align 8
  br label %BB1

SW_C13:                                           ; preds = %BB6
  %B17 = xor <2 x i64> zeroinitializer, splat (i64 42)
  store <2 x i64> %B17, ptr %A7, align 16
  br label %BB1

SW_C14:                                           ; preds = %BB6
  %LGV21 = load double, ptr @G.25, align 8
  %C1 = fcmp ugt <4 x float> splat (float +qnan), splat (float +qnan)
  store <4 x i1> %C1, ptr %A2, align 1
  store <4 x i1> %C1, ptr poison, align 1
  %B24 = udiv i32 %E, -2147483648
  %C22 = fcmp false double %a, %LGV21
  store i1 %C22, ptr %A24, align 1
  store i32 %B24, ptr %A26, align 4
  br label %BB1

SW_C15:                                           ; preds = %BB6
  ret i32 42

SW_C16:                                           ; preds = %BB6
  br label %BB1

SW_C17:                                           ; preds = %BB6
  br label %BB1

T:                                                ; preds = %SW_D2
  %C6 = fcmp oeq double %a, %LGV2
  store i1 %C6, ptr %A7, align 1
  store i1 %C6, ptr %A5, align 1
  br label %BB18

F:                                                ; preds = %SW_D2
  %C48 = fcmp false <4 x float> splat (float +qnan), splat (float 1.000000e+00)
  store <4 x i1> %C48, ptr %A49, align 1
  ret i32 42

T7:                                               ; preds = %SW_D8
  %B3 = ashr i128 1, 170141183460469231731687303715884105727
  store i128 %B3, ptr poison, align 4
  br label %BB6

F8:                                               ; preds = %SW_D8
  %B8 = lshr i16 %L7, %L7
  store i16 %B8, ptr %A7, align 2
  br label %BB6

SW_D12:                                           ; preds = %BB15
  %G9 = getelementptr bfloat, ptr %A39, i32 %2
  store ptr %G9, ptr %A38, align 8
  br label %BB8

SW_C18:                                           ; preds = %BB15
  br label %BB8

SW_C19:                                           ; preds = %SW_C19, %BB15
  %L24 = load i1, ptr %A23, align 1
  store i1 %L24, ptr @G.5, align 1
  br i1 %L24, label %SW_C19, label %BB8

SW_C20:                                           ; preds = %BB15
  %C12 = fcmp false double %a, %a
  store i1 %C12, ptr %A26, align 1
  ret i32 %0

SW_C21:                                           ; preds = %BB15
  ret i32 %0

SW_C22:                                           ; preds = %BB15
  %C43 = fcmp ult double %a, +inf
  store i1 %C43, ptr poison, align 1
  br label %BB8

SW_D3:                                            ; preds = %SW_D3, %BB10
  %L26 = load i1, ptr %A25, align 1
  store i1 %L26, ptr %A28, align 1
  br i1 %L26, label %SW_D3, label %BB2

SW_C23:                                           ; preds = %BB10
  %L12 = load i1, ptr %A11, align 1
  br i1 %L12, label %T8, label %F9

BB7:                                              ; preds = %F9, %BB13
  %C8 = fcmp ole double %a, %LGV2
  store i1 %C8, ptr poison, align 1
  br label %BB2

SW_C24:                                           ; preds = %BB10
  ret i32 %0

SW_D4:                                            ; preds = %SW_D
  %G7 = getelementptr ptr, ptr %A15, i32 %LGV1
  store ptr %G7, ptr @G.32, align 8
  br label %BB3

SW_C25:                                           ; preds = %SW_D
  %C42 = icmp sle i1 %C13, true
  %G = getelementptr ptr, ptr %A11, i32 %0
  store ptr %G, ptr %A9, align 8
  br i1 %C, label %T5, label %F6

BB4:                                              ; preds = %T5
  %B7 = fmul double %a, %LGV2
  store double %B7, ptr %G, align 8
  br i1 %C, label %T10, label %F11

BB9:                                              ; preds = %F11, %T10
  %LGV15 = load i1, ptr @G.34, align 1
  br i1 %LGV15, label %T13, label %F14

BB12:                                             ; preds = %F14, %T13
  %C18 = fcmp uge double %a, 4.940660e-324
  store i1 %C18, ptr poison, align 1
  br label %BB3

T5:                                               ; preds = %SW_C25
  br label %BB4

F6:                                               ; preds = %SW_C25
  %C38 = fcmp false double %a, %a
  store i1 %C38, ptr %A39, align 1
  ret i32 42

T8:                                               ; preds = %SW_C23
  %LGV6 = load bfloat, ptr @G.30, align 2
  %C10 = fcmp ole bfloat 1.000000e+00, %LGV6
  store i1 %C10, ptr poison, align 1
  %L15 = load i128, ptr %A14, align 4
  %C40 = icmp ult i128 %L15, %L15
  store i1 %C40, ptr @G.6, align 1
  switch i128 %L15, label %SW_D16 [
    i128 14654941665975730014, label %SW_C28
    i128 13273189461020534127, label %SW_C29
    i128 9133538278350809244, label %SW_C30
    i128 11290480487677383913, label %SW_C31
    i128 16575010424698069197, label %SW_C32
    i128 9755418490178411479, label %SW_C33
  ]

BB13:                                             ; preds = %SW_C33, %SW_C31, %SW_C30, %SW_C29, %SW_C28, %SW_D16
  %LGV43 = load i16, ptr @G.37, align 2
  %C44 = icmp ugt i16 0, %LGV43
  store i1 %C44, ptr %A39, align 1
  br label %BB7

F9:                                               ; preds = %SW_C23
  %B16 = ashr <4 x i32> %B23, %I
  store <4 x i32> %B16, ptr %A17, align 16
  %C26 = icmp ult <4 x i32> %B16, %B16
  store <4 x i1> %C26, ptr %A24, align 1
  br label %BB7

T10:                                              ; preds = %T10, %BB4
  %L17 = load i1, ptr %A16, align 1
  store i1 %L17, ptr %A4, align 1
  br i1 %C42, label %T10, label %BB9

F11:                                              ; preds = %BB4
  br label %BB9

SW_D20:                                           ; preds = %SW_C7
  %G8 = getelementptr i16, ptr %A2, i32 %0
  store ptr %G8, ptr %A38, align 8
  br label %BB11

SW_C26:                                           ; preds = %SW_C26, %SW_C7
  %L29 = load i1, ptr %A28, align 1
  br i1 %L29, label %SW_C26, label %BB11

SW_C27:                                           ; preds = %BB40, %SW_C7
  %L43 = load i16, ptr %A42, align 2
  switch i16 %L43, label %SW_D44 [
    i16 -18806, label %SW_C45
  ]

BB40:                                             ; preds = %SW_C45, %SW_D44
  %B31 = srem <4 x i32> splat (i32 -2147483648), %I
  store <4 x i32> %B31, ptr @G.2, align 16
  br i1 %C, label %BB11, label %SW_C27

T13:                                              ; preds = %BB9
  br label %BB12

F14:                                              ; preds = %F14, %BB9
  %C17 = fcmp oge double %a, %a
  br i1 %C17, label %F14, label %BB12

SW_D16:                                           ; preds = %T8
  br label %BB13

SW_C28:                                           ; preds = %SW_C28, %T8
  %C14 = icmp sle i32 %E, -2147483648
  store i1 %C14, ptr poison, align 1
  br i1 %B4, label %BB13, label %SW_C28

SW_C29:                                           ; preds = %T8
  br label %BB13

SW_C30:                                           ; preds = %SW_C30, %T8
  br i1 %B4, label %SW_C30, label %BB13

SW_C31:                                           ; preds = %SW_C31, %T8
  %L36 = load i1, ptr %A35, align 1
  br i1 %L36, label %BB13, label %SW_C31

SW_C32:                                           ; preds = %T8
  %LGV37 = load i32, ptr @G.35, align 4
  ret i32 %LGV37

SW_C33:                                           ; preds = %T8
  br label %BB13

SW_D22:                                           ; preds = %SW_C4
  br label %BB14

SW_C34:                                           ; preds = %SW_C34, %SW_C4
  br i1 %C, label %BB14, label %SW_C34

SW_C35:                                           ; preds = %SW_C4
  %B42 = frem double 1.000000e+00, %LGV2
  store double %B42, ptr %A20, align 8
  br label %BB14

SW_C36:                                           ; preds = %SW_C4
  br label %BB14

SW_D17:                                           ; preds = %SW_C5
  br label %BB15

SW_C37:                                           ; preds = %SW_C37, %SW_C5
  %L39 = load i1, ptr %A38, align 1
  %B13 = or i1 %L39, %C
  br i1 %B13, label %BB15, label %SW_C37

SW_D18:                                           ; preds = %SW_D18, %SW_C12
  br i1 %C2, label %SW_D18, label %BB16

SW_C38:                                           ; preds = %SW_C12
  br label %BB16

SW_C39:                                           ; preds = %SW_C12
  br label %BB16

SW_D44:                                           ; preds = %SW_C27
  br label %BB40

SW_C45:                                           ; preds = %SW_C45, %SW_C27
  br i1 %C, label %BB40, label %SW_C45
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
  %A27 = alloca i1, align 1
  store i1 true, ptr %A27, align 1
  %A24 = alloca i1, align 1
  store i1 true, ptr %A24, align 1
  %A6 = alloca i64, align 8
  store i64 9223372036854775807, ptr %A6, align 4
  %A14 = alloca i1, align 1
  store i1 poison, ptr %A14, align 1
  %A4 = alloca i1, align 1
  store i1 true, ptr %A4, align 1
  %A12 = alloca i1, align 1
  store i1 poison, ptr %A12, align 1
  %A11 = alloca double, align 8
  store double poison, ptr %A11, align 8
  %B21 = fdiv double %a, %a
  %A20 = alloca i1, align 1
  store i1 false, ptr %A20, align 1
  %A18 = alloca i1, align 1
  store i1 true, ptr %A18, align 1
  %A10 = alloca i32, align 4
  store i32 0, ptr %A10, align 4
  %A8 = alloca i1, align 1
  store i1 poison, ptr %A8, align 1
  %A2 = alloca i1, align 1
  store i1 poison, ptr %A2, align 1
  %A5 = alloca i1, align 1
  %L11 = load i32, ptr %A10, align 4
  switch i32 %L11, label %SW_D [
    i32 963814894, label %SW_C
    i32 -1621066724, label %SW_C12
    i32 748811193, label %SW_C13
    i32 2074106448, label %SW_C14
    i32 1894824907, label %SW_C15
    i32 1681323792, label %SW_C16
  ]

BB7:                                              ; preds = %SW_C16, %SW_C13, %BB6, %BB2
  %L7 = load double, ptr %A5, align 8
  %C8 = fcmp uno double %a, %L7
  store i1 poison, ptr %A5, align 1
  %A3 = alloca i1, align 1
  %L1 = load double, ptr %A3, align 8
  store i1 poison, ptr %A3, align 1
  %G = getelementptr ptr, ptr %A5, i64 -1
  %A = alloca i1, align 1
  store i1 false, ptr %A, align 1
  %C6 = fcmp oeq double %a, %L1
  %C = fcmp true double %a, 4.940660e-324
  %B12 = fsub double %a, %L7
  %C3 = fcmp ole double %a, %L1
  store i1 %C3, ptr poison, align 1
  %C12 = icmp ne i1 %C3, %C
  store i1 %C8, ptr %G, align 1
  store i1 %C, ptr %A11, align 1
  store double %B12, ptr poison, align 8
  store i1 %C12, ptr @G.34, align 1
  br i1 %C, label %T, label %F

BB:                                               ; preds = %BB1, %T
  %LGV10 = load i1, ptr @G.21, align 1
  %C14 = icmp uge i1 %LGV10, %LGV10
  %LGV = load float, ptr @G.20, align 4
  %B = fdiv double %a, %a
  store i1 %C, ptr %G, align 1
  store double %B, ptr @G.8, align 8
  %B6 = fdiv double %a, +inf
  %C2 = fcmp oeq float f0x7F7FFFFF, 4.200000e+01
  %1 = fptoui double %B6 to i8
  %B8 = sub <2 x i64> splat (i64 -9223372036854775808), splat (i64 1)
  store i1 %C2, ptr %A3, align 1
  %B11 = shl i1 %C6, %LGV10
  %C7 = fcmp true float 4.200000e+01, %LGV
  store <2 x i64> %B8, ptr poison, align 16
  %C9 = fcmp false double %a, %L7
  %B15 = urem i1 %LGV10, %C2
  store i1 %B11, ptr @G, align 1
  store i1 %C7, ptr %A8, align 1
  store i1 %C9, ptr @G, align 1
  store i1 %B15, ptr @G.27, align 1
  store i1 %C14, ptr @G.21, align 1
  ret i8 %1

T:                                                ; preds = %T, %BB7
  %L = load i1, ptr %A, align 1
  %B4 = shl i1 %L, %L
  %B1 = or i1 %L, %C
  %C11 = fcmp oge double %a, %a
  %B17 = fsub double %a, f0x7FEFFFFFFFFFFFFF
  store i1 %B4, ptr %A5, align 1
  %C5 = icmp slt i1 %L, %L
  store i1 %C5, ptr %A2, align 1
  store i1 %C11, ptr @G.6, align 1
  store double %B17, ptr poison, align 8
  br i1 %B1, label %T, label %BB

F:                                                ; preds = %BB7
  %B2 = srem <4 x i32> zeroinitializer, splat (i32 42)
  %B9 = lshr <4 x i32> %B2, %B2
  %B5 = or i1 %C, %C3
  %B7 = srem i1 %B5, false
  store <4 x i32> %B2, ptr poison, align 16
  store i1 %B7, ptr @G, align 1
  br i1 %C6, label %T2, label %F3

BB1:                                              ; preds = %F3, %T2
  %C1 = fcmp oeq double +qnan, +inf
  %B3 = sdiv i1 %C1, true
  store i1 %C1, ptr %A2, align 1
  %C4 = fcmp ole float 1.401300e-45, +inf
  store i1 %C4, ptr poison, align 1
  store i1 %B3, ptr @G.22, align 1
  %B20 = lshr i1 %C8, %C4
  store <4 x i32> %B9, ptr @G.14, align 16
  store i1 %C4, ptr @G, align 1
  store i1 %B20, ptr @G.6, align 1
  br label %BB

SW_D:                                             ; preds = %BB2, %0
  %C29 = fcmp ult double %a, %a
  %L19 = load i1, ptr %A5, align 1
  %B18 = udiv i1 %L19, false
  %L8 = load i64, ptr %A6, align 4
  store i1 %C29, ptr %A27, align 1
  switch i64 %L8, label %SW_D9 [
    i64 7785169783051395990, label %SW_C10
    i64 -6671869159978951887, label %SW_C11
    i64 7024018318209221070, label %SW_C17
    i64 -2073765434027392886, label %SW_C18
    i64 7925376751702861399, label %SW_C19
    i64 3194491715952951629, label %SW_C20
    i64 502336741674304971, label %SW_C21
    i64 1469477920643997764, label %SW_C22
  ]

BB2:                                              ; preds = %SW_C22, %SW_C21, %SW_C20, %SW_C19, %SW_C17, %SW_C11, %SW_D9
  store i1 %L19, ptr %A12, align 1
  store i1 %B18, ptr %A14, align 1
  br i1 %L19, label %SW_D, label %BB7

SW_C:                                             ; preds = %BB6, %0
  %B16 = or i64 1, 42
  %C10 = fcmp ugt double %a, %a
  store i64 %B16, ptr @G.39, align 4
  br i1 %C10, label %T7, label %F8

BB6:                                              ; preds = %F8, %T7
  %C21 = fcmp uno double %B21, %a
  store i1 %C21, ptr %A14, align 1
  br i1 %C10, label %SW_C, label %BB7

SW_C12:                                           ; preds = %0
  ret i8 127

SW_C13:                                           ; preds = %0
  %C25 = icmp sle i64 4294967296, -9223372036854775808
  store i1 %C25, ptr poison, align 1
  %B13 = lshr i128 -1, 0
  store i128 %B13, ptr @G.26, align 4
  br label %BB7

SW_C14:                                           ; preds = %0
  %LGV22 = load i8, ptr @G.24, align 1
  ret i8 %LGV22

SW_C15:                                           ; preds = %0
  %LGV1 = load half, ptr @G.38, align 2
  %C15 = fcmp false half %LGV1, 5.960460e-08
  %C13 = fcmp true half 6.550400e+04, %LGV1
  store i1 %C13, ptr %A14, align 1
  store i1 %C15, ptr poison, align 1
  ret i8 1

SW_C16:                                           ; preds = %0
  %B14 = frem double %a, %a
  %G16 = getelementptr double, ptr %A10, i32 %L11
  store ptr %G16, ptr @G.28, align 8
  %B10 = frem double %a, +inf
  store double %B10, ptr %A11, align 8
  store double %B10, ptr @G.31, align 8
  store double %B14, ptr %A4, align 8
  br label %BB7

T2:                                               ; preds = %T2, %F
  %L5 = load i1, ptr %A4, align 1
  br i1 %L5, label %T2, label %BB1

F3:                                               ; preds = %F
  %B19 = ashr <4 x i32> %B9, %B9
  store <4 x i32> %B19, ptr @G.2, align 16
  br label %BB1

T7:                                               ; preds = %SW_C
  br label %BB6

F8:                                               ; preds = %SW_C
  br label %BB6

SW_D9:                                            ; preds = %SW_D
  br label %BB2

SW_C10:                                           ; preds = %SW_D
  ret i8 127

SW_C11:                                           ; preds = %SW_C11, %SW_D
  %L25 = load i1, ptr %A24, align 1
  br i1 %L25, label %SW_C11, label %BB2

SW_C17:                                           ; preds = %SW_D
  br label %BB2

SW_C18:                                           ; preds = %SW_D
  %LGV26 = load i8, ptr @G.40, align 1
  ret i8 %LGV26

SW_C19:                                           ; preds = %SW_D
  br label %BB2

SW_C20:                                           ; preds = %SW_C20, %SW_D
  %L28 = load i1, ptr %A27, align 1
  br i1 %L28, label %BB2, label %SW_C20

SW_C21:                                           ; preds = %SW_C21, %SW_D
  br i1 %B18, label %BB2, label %SW_C21

SW_C22:                                           ; preds = %SW_D
  br label %BB2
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
