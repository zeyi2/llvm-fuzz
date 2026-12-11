; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+f,+zicond,+zfh,+zvkb,+zbkb,+zfhmin,+m,+zba,+zihintpause -O3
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
@G.26 = global ptr poison
@G.27 = global i64 0
@G.28 = global i16 32767
@G.29 = global bfloat 9.183550e-41
@G.30 = global i32 0
@G.31 = global half +qnan
@G.32 = global double 1.000000e+00
@G.33 = global double f0x7FEFFFFFFFFFFFFF
@G.34 = global i32 2147483647
@G.35 = global i1 false
@G.36 = global i128 1
@G.37 = global i1 false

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
  %A46 = alloca i1, align 1
  store i1 poison, ptr %A46, align 1
  %A38 = alloca i1, align 1
  store i1 false, ptr %A38, align 1
  %A29 = alloca i1, align 1
  store i1 true, ptr %A29, align 1
  %A12 = alloca i1, align 1
  store i1 poison, ptr %A12, align 1
  %A28 = alloca i1, align 1
  store i1 false, ptr %A28, align 1
  %A26 = alloca bfloat, align 2
  store bfloat poison, ptr %A26, align 2
  %A20 = alloca i1, align 1
  store i1 true, ptr %A20, align 1
  %A18 = alloca i1, align 1
  store i1 true, ptr %A18, align 1
  %A14 = alloca i1, align 1
  store i1 true, ptr %A14, align 1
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

BB:                                               ; preds = %BB11, %BB8, %SW_C4, %SW_C3, %BB12, %BB3
  %1 = phi <4 x i32> [ zeroinitializer, %BB11 ], [ %LGV, %BB8 ], [ splat (i32 1), %SW_C4 ], [ splat (i32 42), %SW_C3 ], [ %LGV, %BB12 ], [ splat (i32 -1), %BB3 ]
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
  switch i1 %C3, label %SW_D4 [
    i1 true, label %SW_C25
  ]

BB3:                                              ; preds = %BB9, %SW_D4
  br label %BB

SW_C:                                             ; preds = %start
  %L7 = load i16, ptr %A6, align 2
  store i16 %L7, ptr @G.19, align 2
  %E = extractelement <4 x i32> %I, i8 %L
  store i32 %E, ptr @G.7, align 4
  %B10 = or i16 0, %L7
  store i16 %B10, ptr %A29, align 2
  switch i16 %L7, label %SW_D8 [
    i16 10452, label %SW_C10
  ]

BB5:                                              ; preds = %BB1, %BB5
  %LGV24 = load half, ptr @G.31, align 2
  %LGV17 = load i64, ptr @G.27, align 4
  %B18 = add i64 -9223372036854775808, %LGV17
  store i64 %B18, ptr @G.27, align 4
  br i1 %C5, label %BB5, label %BB10

BB10:                                             ; preds = %BB5
  %2 = phi half [ %LGV24, %BB5 ]
  %LGV23 = load bfloat, ptr @G.29, align 2
  %B24 = fdiv bfloat 4.200000e+01, %LGV23
  store bfloat %B24, ptr %A26, align 2
  store half %2, ptr %A26, align 2
  switch i32 %0, label %SW_D3 [
    i32 1671657227, label %SW_C23
    i32 -1756904535, label %SW_C24
  ]

BB2:                                              ; preds = %BB7, %SW_D3
  %L19 = load i1, ptr %A18, align 1
  br i1 %L19, label %T13, label %F14

BB12:                                             ; preds = %F14, %T13
  br label %BB

SW_C3:                                            ; preds = %SW_C3, %start
  %LGV10 = load i1, ptr @G.6, align 1
  %B = shl i32 %LGV1, 42
  store i32 %B, ptr %A1, align 4
  br i1 %LGV10, label %SW_C3, label %BB

SW_C4:                                            ; preds = %start
  br label %BB

SW_C5:                                            ; preds = %start
  %LGV11 = load i32, ptr @G.18, align 4
  store i32 %LGV11, ptr %A5, align 4
  store i32 %LGV11, ptr %A26, align 4
  switch i32 %LGV11, label %SW_D12 [
    i32 -637726224, label %SW_C18
    i32 -608985386, label %SW_C19
    i32 1750926745, label %SW_C20
    i32 1952821646, label %SW_C21
    i32 1180934287, label %SW_C22
  ]

BB8:                                              ; preds = %BB40, %SW_C19, %SW_C18, %SW_D12
  %C20 = fcmp ole double %a, %a
  store i1 %C20, ptr poison, align 1
  br label %BB

SW_C6:                                            ; preds = %BB11, %start
  %L15 = load i1, ptr %A14, align 1
  br i1 %L15, label %T12, label %F13

BB11:                                             ; preds = %BB13
  %C9 = fcmp one double %a, f0x7FEFFFFFFFFFFFFF
  store i1 %C9, ptr @G.15, align 1
  br i1 %C9, label %BB, label %SW_C6

SW_C7:                                            ; preds = %start
  %LGV3 = load i16, ptr @G.11, align 2
  %C4 = icmp slt i16 1, %LGV3
  store i1 %C4, ptr %A1, align 1
  ret i32 %0

SW_C8:                                            ; preds = %start
  %LGV19 = load i16, ptr @G.28, align 2
  %LGV12 = load i32, ptr @G.7, align 4
  %B20 = xor i16 256, %LGV19
  %C11 = icmp ult i32 %LGV12, %0
  store i1 %C11, ptr %A6, align 1
  store i16 %B20, ptr @G.11, align 2
  ret i32 %LGV12

SW_C9:                                            ; preds = %start
  ret i32 %0

SW_D8:                                            ; preds = %SW_C
  %LGV9 = load i1, ptr @G.6, align 1
  %C2 = icmp uge i1 %LGV9, true
  %L11 = load i1, ptr %A10, align 1
  store i1 %C2, ptr poison, align 1
  store i1 %LGV9, ptr @G, align 1
  br i1 %L11, label %T7, label %F8

BB6:                                              ; preds = %F8, %T7
  %C5 = icmp ugt i16 %L7, -1
  %LGV22 = load <4 x i32>, ptr @G.14, align 16
  %B23 = mul <4 x i32> %LGV22, %LGV
  store <4 x i32> %B23, ptr @G.14, align 16
  store i1 %C5, ptr %A2, align 1
  store <4 x i32> %LGV22, ptr %A5, align 16
  store <4 x i32> %B23, ptr %A26, align 16
  switch i32 %LGV1, label %SW_D2 [
    i32 -1511306095, label %SW_C11
    i32 1535392864, label %SW_C12
    i32 -808852141, label %SW_C13
    i32 430897025, label %SW_C14
    i32 1292181252, label %SW_C15
    i32 1602174823, label %SW_C16
    i32 -1816059589, label %SW_C17
  ]

BB1:                                              ; preds = %SW_C17, %SW_C16, %SW_C14, %SW_C13, %SW_C12, %BB14
  %B4 = shl i1 %L11, %C5
  store i1 %B4, ptr @G, align 1
  br label %BB5

SW_C10:                                           ; preds = %SW_C
  %C19 = fcmp olt double %a, %a
  %L29 = load i1, ptr %A28, align 1
  br i1 %L29, label %T26, label %F27

BB25:                                             ; preds = %F27, %T26
  %B32 = frem double %a, %a
  store i1 %C19, ptr @G.12, align 1
  store i1 %C19, ptr @G, align 1
  store double %B32, ptr %A29, align 8
  ret i32 %LGV1

SW_D2:                                            ; preds = %BB14, %BB6
  %B14 = udiv i1 %C5, %LGV9
  store i1 %B14, ptr %A15, align 1
  br i1 %B14, label %T, label %F

BB18:                                             ; preds = %BB15
  %LGV15 = load i32, ptr @G.34, align 4
  %LGV4 = load <8 x i8>, ptr @G.23, align 8
  switch i32 %LGV15, label %SW_D16 [
    i32 -235525562, label %SW_C26
    i32 -1461735770, label %SW_C27
  ]

BB14:                                             ; preds = %SW_C27, %SW_C26, %SW_D16
  %LGV13 = load <2 x i64>, ptr @G.16, align 16
  %LGV20 = load i128, ptr @G.13, align 4
  %B15 = sub <2 x i64> zeroinitializer, %LGV13
  %C21 = icmp sge i128 42, %LGV20
  store i1 %C21, ptr %A6, align 1
  %B5 = shl <8 x i8> splat (i8 -1), %LGV4
  store <2 x i64> %B15, ptr @G.16, align 16
  store <8 x i8> %B5, ptr %A9, align 8
  store <2 x i64> %B15, ptr @G.16, align 16
  br i1 %C, label %SW_D2, label %BB1

SW_C11:                                           ; preds = %BB6
  ret i32 42

SW_C12:                                           ; preds = %BB6
  %B1 = fadd double %a, %LGV2
  store double %B1, ptr %A3, align 8
  br label %BB1

SW_C13:                                           ; preds = %BB6
  %B17 = xor <2 x i64> zeroinitializer, splat (i64 42)
  store <2 x i64> %B17, ptr %A7, align 16
  br label %BB1

SW_C14:                                           ; preds = %BB6
  %LGV21 = load double, ptr @G.25, align 8
  %C30 = fcmp oeq double %a, %LGV21
  %C1 = fcmp ugt <4 x float> splat (float +qnan), splat (float +qnan)
  store <4 x i1> %C1, ptr %A2, align 1
  store <4 x i1> %C1, ptr poison, align 1
  %C22 = fcmp false double %a, %LGV21
  store i1 %C22, ptr %A24, align 1
  store i1 %C30, ptr @G.12, align 1
  br label %BB1

SW_C15:                                           ; preds = %BB6
  ret i32 42

SW_C16:                                           ; preds = %BB6
  br label %BB1

SW_C17:                                           ; preds = %BB6
  br label %BB1

T:                                                ; preds = %SW_D2
  switch i8 %L, label %SW_D17 [
    i8 34, label %SW_C28
    i8 -5, label %SW_C29
    i8 -99, label %SW_C30
    i8 -16, label %SW_C31
    i8 49, label %SW_C32
    i8 40, label %SW_C33
    i8 -18, label %SW_C34
    i8 -110, label %SW_C35
  ]

BB15:                                             ; preds = %SW_C34, %SW_C33, %SW_C32, %SW_C31, %SW_C30, %SW_C29, %SW_C28, %SW_D17
  %C6 = fcmp oeq double %a, %LGV2
  store i1 %C6, ptr %A7, align 1
  store i1 %C6, ptr %A5, align 1
  br label %BB18

F:                                                ; preds = %SW_D2
  ret i32 42

T7:                                               ; preds = %SW_D8
  %3 = phi double [ %LGV2, %SW_D8 ]
  store double %3, ptr poison, align 8
  br label %BB6

F8:                                               ; preds = %SW_D8
  %B8 = lshr i16 %L7, %L7
  %C8 = icmp eq i128 0, 42
  store i16 %B8, ptr %A7, align 2
  store i1 %C8, ptr %A3, align 1
  store i1 %C8, ptr %A26, align 1
  br label %BB6

SW_D12:                                           ; preds = %SW_C5
  br label %BB8

SW_C18:                                           ; preds = %SW_C5
  %C10 = fcmp olt double %a, %a
  store i1 %C10, ptr %A12, align 1
  br label %BB8

SW_C19:                                           ; preds = %SW_C19, %SW_C5
  %L24 = load i1, ptr %A23, align 1
  store i1 %L24, ptr @G.5, align 1
  br i1 %L24, label %SW_C19, label %BB8

SW_C20:                                           ; preds = %SW_C5
  ret i32 %0

SW_C21:                                           ; preds = %SW_C5
  ret i32 %0

SW_C22:                                           ; preds = %SW_C5
  %LGV41 = load i1, ptr @G.37, align 1
  switch i1 %LGV41, label %SW_D42 [
    i1 false, label %SW_C43
    i1 true, label %SW_C44
  ]

BB40:                                             ; preds = %SW_C44
  br label %BB8

SW_D3:                                            ; preds = %SW_D3, %BB10
  %L26 = load i1, ptr %A25, align 1
  br i1 %L26, label %SW_D3, label %BB2

SW_C23:                                           ; preds = %BB10
  %L12 = load i1, ptr %A11, align 1
  store i1 %L12, ptr %A26, align 1
  br i1 %L12, label %T8, label %F9

BB7:                                              ; preds = %F9, %T8
  br label %BB2

SW_C24:                                           ; preds = %BB10
  ret i32 %0

SW_D4:                                            ; preds = %SW_D
  %C28 = fcmp ule double %a, %B6
  store i1 %C28, ptr %A26, align 1
  br label %BB3

SW_C25:                                           ; preds = %SW_D
  %G = getelementptr ptr, ptr %A11, i32 %0
  store ptr %G, ptr %A9, align 8
  br i1 %C, label %T5, label %F6

BB4:                                              ; preds = %T5
  %B7 = fmul double %a, %LGV2
  store double %B7, ptr %G, align 8
  store double %B7, ptr %G, align 8
  br i1 %C, label %T10, label %F11

BB9:                                              ; preds = %F11, %T10
  br label %BB3

T5:                                               ; preds = %SW_C25
  br label %BB4

F6:                                               ; preds = %SW_C25
  ret i32 42

T8:                                               ; preds = %SW_C23
  br label %BB7

F9:                                               ; preds = %SW_C23
  %B16 = ashr <4 x i32> %B23, %I
  store <4 x i32> %B16, ptr %A17, align 16
  %C26 = icmp ult <4 x i32> %B16, %B16
  store <4 x i1> %C26, ptr %A24, align 1
  store <4 x i1> %C26, ptr poison, align 1
  br label %BB7

T10:                                              ; preds = %T10, %BB4
  %L17 = load i1, ptr %A16, align 1
  br i1 %L17, label %T10, label %BB9

F11:                                              ; preds = %BB4
  %B9 = urem i8 16, %L
  store i8 %B9, ptr %G, align 1
  br label %BB9

T12:                                              ; preds = %SW_C6
  br i1 %C, label %T14, label %F15

BB13:                                             ; preds = %T14
  br label %BB11

F13:                                              ; preds = %SW_C6
  ret i32 -1

T13:                                              ; preds = %BB2
  br label %BB12

F14:                                              ; preds = %F14, %BB2
  %L21 = load i1, ptr %A20, align 1
  store i1 %L21, ptr %A26, align 1
  br i1 %L21, label %F14, label %BB12

T14:                                              ; preds = %T12
  %C45 = icmp eq i1 %L15, true
  store i1 %C45, ptr %A46, align 1
  br label %BB13

F15:                                              ; preds = %T12
  %LGV18 = load i32, ptr @G.30, align 4
  store i32 %LGV18, ptr poison, align 4
  ret i32 %LGV18

T26:                                              ; preds = %SW_C10
  br label %BB25

F27:                                              ; preds = %SW_C10
  br label %BB25

SW_D16:                                           ; preds = %BB18
  br label %BB14

SW_C26:                                           ; preds = %SW_C26, %BB18
  %LGV28 = load i1, ptr @G.15, align 1
  %B31 = shl i1 %LGV28, %C5
  %L30 = load i1, ptr %A29, align 1
  store i1 %B31, ptr poison, align 1
  br i1 %L30, label %SW_C26, label %BB14

SW_C27:                                           ; preds = %BB18
  br label %BB14

SW_D17:                                           ; preds = %T
  br label %BB15

SW_C28:                                           ; preds = %SW_C28, %T
  br i1 %B14, label %SW_C28, label %BB15

SW_C29:                                           ; preds = %SW_C29, %T
  br i1 %C2, label %SW_C29, label %BB15

SW_C30:                                           ; preds = %T
  br label %BB15

SW_C31:                                           ; preds = %SW_C31, %T
  br i1 %C2, label %BB15, label %SW_C31

SW_C32:                                           ; preds = %SW_C32, %T
  br i1 %B14, label %SW_C32, label %BB15

SW_C33:                                           ; preds = %SW_C33, %T
  %L39 = load i1, ptr %A38, align 1
  br i1 %L39, label %SW_C33, label %BB15

SW_C34:                                           ; preds = %T
  br label %BB15

SW_C35:                                           ; preds = %T
  ret i32 1

SW_D42:                                           ; preds = %SW_C22
  ret i32 -1

SW_C43:                                           ; preds = %SW_C22
  ret i32 2147483647

SW_C44:                                           ; preds = %SW_C22
  br label %BB40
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
  %A20 = alloca i1, align 1
  %L3 = load i128, ptr %A20, align 4
  store i1 false, ptr %A20, align 1
  %G17 = getelementptr double, ptr %A20, i64 0
  %L2 = load i128, ptr %G17, align 4
  %C11 = fcmp uno double %a, %a
  %A18 = alloca i1, align 1
  store i1 true, ptr %A18, align 1
  %A10 = alloca i32, align 4
  store i32 0, ptr %A10, align 4
  %B16 = or i128 %L2, %L3
  %A8 = alloca i1, align 1
  store i1 poison, ptr %A8, align 1
  %A2 = alloca i1, align 1
  store i1 poison, ptr %A2, align 1
  %A5 = alloca i1, align 1
  %L11 = load i32, ptr %A10, align 4
  store i1 %C11, ptr @G, align 1
  store ptr %G17, ptr %A18, align 8
  store i128 %B16, ptr @G.36, align 4
  switch i32 %L11, label %SW_D [
    i32 963814894, label %SW_C
    i32 -1621066724, label %SW_C12
    i32 748811193, label %SW_C13
    i32 2074106448, label %SW_C14
    i32 1894824907, label %SW_C15
    i32 1681323792, label %SW_C16
  ]

BB7:                                              ; preds = %SW_C16, %SW_C13, %SW_C, %SW_D
  %LGV11 = load double, ptr @G.32, align 8
  %L7 = load double, ptr %A5, align 8
  %C8 = fcmp uno double %a, %L7
  store i1 poison, ptr %A5, align 1
  %C12 = fcmp ult double %L7, %LGV11
  %A3 = alloca i1, align 1
  %L1 = load double, ptr %A3, align 8
  store i1 poison, ptr %A3, align 1
  %G = getelementptr ptr, ptr %A5, i64 -1
  %A = alloca i1, align 1
  store i1 false, ptr %A, align 1
  %C6 = fcmp oeq double %a, %L1
  %C = fcmp true double %a, 4.940660e-324
  %C3 = fcmp ole double %a, %L1
  store i1 %C3, ptr poison, align 1
  store i1 %C8, ptr %G, align 1
  br i1 %C, label %T, label %F

BB:                                               ; preds = %F, %T
  %LGV10 = load i1, ptr @G.21, align 1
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
  %C7 = fcmp ueq float 4.200000e+01, %LGV
  %B13 = fmul double %a, %a
  store <2 x i64> %B8, ptr poison, align 16
  %C9 = fcmp false double %a, %L7
  store i1 %B11, ptr @G, align 1
  store i1 %C7, ptr %A8, align 1
  store i1 %C9, ptr @G, align 1
  store double %B13, ptr @G.4, align 8
  ret i8 %1

T:                                                ; preds = %T, %BB7
  %L = load i1, ptr %A, align 1
  %B4 = shl i1 %L, %C12
  %B1 = or i1 %L, %C
  store i1 %B4, ptr %A5, align 1
  %C5 = icmp slt i1 %L, %L
  store i1 %C5, ptr %A2, align 1
  br i1 %B1, label %T, label %BB

F:                                                ; preds = %BB7
  %B2 = srem <4 x i32> zeroinitializer, splat (i32 42)
  %B9 = lshr <4 x i32> %B2, %B2
  %B14 = fadd double %a, %L7
  %B5 = or i1 %C, %C3
  %B7 = srem i1 %B5, false
  store <4 x i32> %B2, ptr poison, align 16
  store i1 %B7, ptr @G, align 1
  %C1 = fcmp oeq double %B14, +inf
  %B3 = sdiv i1 %C1, true
  store i1 %C1, ptr %A2, align 1
  %C4 = fcmp ole float 1.401300e-45, +inf
  store i1 %C4, ptr poison, align 1
  store i1 %B3, ptr @G.22, align 1
  store <4 x i32> %B9, ptr @G.14, align 16
  br label %BB

SW_D:                                             ; preds = %SW_D, %0
  %L19 = load i1, ptr %A18, align 1
  br i1 %L19, label %SW_D, label %BB7

SW_C:                                             ; preds = %SW_C, %0
  %LGV1 = load double, ptr @G.33, align 8
  %L21 = load i1, ptr %A20, align 1
  %C13 = fcmp ord double %a, %LGV1
  store i1 %C13, ptr %A20, align 1
  br i1 %L21, label %SW_C, label %BB7

SW_C12:                                           ; preds = %0
  %B15 = shl i64 9223372036854775807, -9223372036854775808
  %G14 = getelementptr ptr, ptr %A18, i1 %C11
  store ptr %G14, ptr @G.26, align 8
  store i64 %B15, ptr @G.10, align 4
  ret i8 127

SW_C13:                                           ; preds = %0
  %C25 = icmp sle i64 4294967296, -9223372036854775808
  store i1 %C25, ptr poison, align 1
  br label %BB7

SW_C14:                                           ; preds = %0
  %LGV22 = load i8, ptr @G.24, align 1
  %C10 = icmp eq i8 %LGV22, %LGV22
  store i1 %C10, ptr @G.12, align 1
  ret i8 %LGV22

SW_C15:                                           ; preds = %0
  %B12 = sdiv i16 42, 42
  store i16 %B12, ptr @G.11, align 2
  %C15 = fcmp uno double 4.940660e-324, %a
  store i1 %C15, ptr @G.35, align 1
  ret i8 1

SW_C16:                                           ; preds = %0
  %B10 = fdiv double %a, %a
  store double %B10, ptr poison, align 8
  %G16 = getelementptr i128, ptr %A8, i32 -2147483648
  store ptr %G16, ptr @G.26, align 8
  br label %BB7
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
