; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zicond,+zfh,+zbkb,+zicsr,+zvkb -O3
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
@G.23 = global ptr poison
@G.24 = global float 1.401300e-45
@G.25 = global <4 x i32> splat (i32 1)
@G.26 = global i16 32767
@G.27 = global <2 x i1> splat (i1 true)
@G.28 = global <2 x i64> zeroinitializer
@G.29 = global bfloat 3.389530e+38
@G.30 = global i1 false
@G.31 = global double 4.940660e-324
@G.32 = global i128 170141183460469231731687303715884105727
@G.33 = global double 4.200000e+01
@G.34 = global half 6.550400e+04
@G.35 = global ptr poison
@G.36 = global double 4.940660e-324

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
  %A30 = alloca i1, align 1
  store i1 poison, ptr %A30, align 1
  %A3 = alloca <2 x i64>, align 16
  store <2 x i64> poison, ptr %A3, align 16
  %A28 = alloca i1, align 1
  store i1 false, ptr %A28, align 1
  %A19 = alloca double, align 8
  store double poison, ptr %A19, align 8
  %A41 = alloca i1, align 1
  store i1 false, ptr %A41, align 1
  %A39 = alloca i1, align 1
  store i1 false, ptr %A39, align 1
  %A37 = alloca i1, align 1
  store i1 true, ptr %A37, align 1
  %A14 = alloca i64, align 8
  store i64 4294967296, ptr %A14, align 4
  %A18 = alloca i1, align 1
  store i1 poison, ptr %A18, align 1
  %A12 = alloca double, align 8
  store double poison, ptr %A12, align 8
  %A36 = alloca i1, align 1
  store i1 poison, ptr %A36, align 1
  %A32 = alloca i1, align 1
  store i1 poison, ptr %A32, align 1
  %A31 = alloca <4 x i1>, align 1
  store <4 x i1> poison, ptr %A31, align 1
  %A29 = alloca i1, align 1
  store i1 false, ptr %A29, align 1
  %A16 = alloca i1, align 1
  store i1 false, ptr %A16, align 1
  %A9 = alloca ptr, align 8
  %L18 = load i16, ptr %A9, align 2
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
  %B20 = sub i16 %L18, 42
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

BB:                                               ; preds = %SW_C6, %BB9, %SW_C4, %SW_C3, %BB2, %BB3
  %1 = phi <4 x i32> [ zeroinitializer, %SW_C6 ], [ %LGV, %BB9 ], [ splat (i32 1), %SW_C4 ], [ splat (i32 42), %SW_C3 ], [ %LGV, %BB2 ], [ splat (i32 -1), %BB3 ]
  store <4 x i32> %1, ptr @G.17, align 16
  %C7 = fcmp ugt double %a, %LGV2
  store i1 %C7, ptr %A7, align 1
  store i1 %C7, ptr @G.30, align 1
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

BB3:                                              ; preds = %BB13, %SW_D4
  br label %BB

SW_C:                                             ; preds = %start
  %L7 = load i16, ptr %A6, align 2
  store i16 %L7, ptr @G.19, align 2
  %E = extractelement <4 x i32> %I, i8 %L
  store i32 %E, ptr @G.7, align 4
  switch i16 %L7, label %SW_D8 [
    i16 10452, label %SW_C10
  ]

BB5:                                              ; preds = %BB1, %BB5
  %LGV34 = load i16, ptr @G.26, align 2
  %C35 = icmp eq i16 %L7, %LGV34
  store i1 %C35, ptr %A36, align 1
  br i1 %C5, label %BB5, label %BB10

BB10:                                             ; preds = %BB5
  %LGV16 = load i128, ptr @G.32, align 4
  %LGV15 = load i1, ptr @G.12, align 1
  %L17 = load i1, ptr %A16, align 1
  store i128 %LGV16, ptr %A28, align 4
  switch i128 %LGV16, label %SW_D19 [
    i128 4107965347772158825, label %SW_C30
    i128 4532911118143212158, label %SW_C31
    i128 11432535906782175503, label %SW_C32
    i128 4564757692146107830, label %SW_C33
    i128 17048995904316093036, label %SW_C34
  ]

BB14:                                             ; preds = %SW_C34, %SW_C33, %SW_C32, %SW_C31, %SW_C30, %SW_D19
  store i1 %LGV15, ptr %A29, align 1
  switch i1 %L17, label %SW_D18 [
    i1 false, label %SW_C26
    i1 true, label %SW_C27
  ]

BB11:                                             ; preds = %SW_C26, %SW_D18
  switch i32 %0, label %SW_D3 [
    i32 1671657227, label %SW_C23
    i32 -1756904535, label %SW_C24
  ]

BB2:                                              ; preds = %BB7, %BB24
  %B13 = urem <2 x i64> splat (i64 4294967296), zeroinitializer
  store <2 x i64> %B13, ptr @G.28, align 16
  store <2 x i64> %B13, ptr poison, align 16
  br label %BB

SW_C3:                                            ; preds = %SW_C3, %start
  %LGV10 = load i1, ptr @G.6, align 1
  %B = shl i32 %LGV1, 42
  store i32 %B, ptr %A1, align 4
  store i32 %B, ptr %A29, align 4
  br i1 %LGV10, label %SW_C3, label %BB

SW_C4:                                            ; preds = %start
  %C20 = icmp sle i16 256, -32768
  store i1 %C20, ptr @G.15, align 1
  br label %BB

SW_C5:                                            ; preds = %start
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
  %LGV14 = load i1, ptr @G, align 1
  br i1 %LGV14, label %T10, label %F11

BB9:                                              ; preds = %F11, %T10
  %C15 = fcmp oge double %a, %a
  %B18 = fdiv double %a, %LGV2
  store i1 %C15, ptr @G.15, align 1
  store double %B18, ptr %A19, align 8
  br label %BB

SW_C6:                                            ; preds = %SW_C6, %start
  %C9 = fcmp one double %a, f0x7FEFFFFFFFFFFFFF
  br i1 %C9, label %BB, label %SW_C6

SW_C7:                                            ; preds = %start
  %LGV3 = load i16, ptr @G.11, align 2
  %C4 = icmp slt i16 1, %LGV3
  store i1 %C4, ptr %A1, align 1
  ret i32 %0

SW_C8:                                            ; preds = %start
  %LGV12 = load i32, ptr @G.7, align 4
  %C11 = icmp ult i32 %LGV12, %0
  store i1 %C11, ptr %A6, align 1
  store i32 %LGV12, ptr %A28, align 4
  ret i32 %LGV12

SW_C9:                                            ; preds = %start
  ret i32 %0

SW_D8:                                            ; preds = %SW_C
  %C24 = icmp ule i32 %E, -2147483648
  %LGV9 = load i1, ptr @G.6, align 1
  %C2 = icmp uge i1 %LGV9, true
  %L11 = load i1, ptr %A10, align 1
  %B44 = fadd double %LGV2, %a
  store i1 %C2, ptr poison, align 1
  store double %B44, ptr @G.4, align 8
  br i1 %L11, label %T7, label %F8

BB6:                                              ; preds = %F8, %T7
  %LGV27 = load double, ptr @G.36, align 8
  %C5 = icmp ugt i16 %L7, -1
  %LGV22 = load <4 x i32>, ptr @G.14, align 16
  %B23 = mul <4 x i32> %LGV22, %LGV
  %B28 = fdiv double %a, %LGV27
  store <4 x i32> %B23, ptr @G.14, align 16
  store i1 %C5, ptr %A2, align 1
  store <4 x i32> %LGV22, ptr %A5, align 16
  store <4 x i32> %B23, ptr poison, align 16
  %B11 = srem <4 x i32> %B23, %LGV22
  store double %B28, ptr %A3, align 8
  switch i32 %LGV1, label %SW_D2 [
    i32 -1511306095, label %SW_C11
    i32 1535392864, label %SW_C12
    i32 -808852141, label %SW_C13
    i32 430897025, label %SW_C14
    i32 1292181252, label %SW_C15
    i32 1602174823, label %SW_C16
    i32 -1816059589, label %SW_C17
  ]

BB1:                                              ; preds = %SW_C17, %SW_C16, %SW_C14, %SW_C13, %SW_C12, %BB12
  %B4 = shl i1 %L11, %C5
  store i1 %B4, ptr @G, align 1
  store i1 %B4, ptr poison, align 1
  %C12 = icmp eq i1 %B4, %C5
  store i1 %C12, ptr %A12, align 1
  br label %BB5

SW_C10:                                           ; preds = %SW_C
  %C19 = fcmp olt double %a, %a
  store i1 %C19, ptr @G.12, align 1
  store i1 %C19, ptr @G, align 1
  ret i32 %LGV1

SW_D2:                                            ; preds = %BB12, %BB6
  %2 = phi <8 x i8> [ zeroinitializer, %BB12 ], [ splat (i8 -128), %BB6 ]
  %B14 = udiv i1 %C5, %LGV9
  store i1 %B14, ptr %A15, align 1
  store <8 x i8> %2, ptr poison, align 8
  br i1 %C, label %T, label %F

BB18:                                             ; preds = %T
  %LGV13 = load <2 x i64>, ptr @G.16, align 16
  %LGV20 = load i128, ptr @G.13, align 4
  %B15 = sub <2 x i64> zeroinitializer, %LGV13
  %C21 = icmp sge i128 42, %LGV20
  store i1 %C21, ptr %A6, align 1
  store <2 x i64> %B15, ptr @G.16, align 16
  store <2 x i64> %LGV13, ptr %A3, align 16
  switch i16 %L7, label %SW_D17 [
    i16 -29531, label %SW_C28
  ]

BB12:                                             ; preds = %SW_C28, %SW_D17
  %C30 = icmp ugt i1 %C6, %B14
  store <2 x i64> %B15, ptr @G.16, align 16
  store i1 %C24, ptr %A14, align 1
  store i1 %C30, ptr poison, align 1
  br i1 %B14, label %SW_D2, label %BB1

SW_C11:                                           ; preds = %BB6
  %B9 = fadd double %a, %LGV2
  %G46 = getelementptr double, ptr %A10, i32 %LGV1
  store double %B9, ptr %A12, align 8
  store ptr %G46, ptr @G.23, align 8
  ret i32 42

SW_C12:                                           ; preds = %BB6
  br label %BB1

SW_C13:                                           ; preds = %BB6
  %B17 = xor <2 x i64> zeroinitializer, splat (i64 42)
  store <2 x i64> %B17, ptr %A7, align 16
  store <2 x i64> %B17, ptr @G.16, align 16
  br label %BB1

SW_C14:                                           ; preds = %BB6
  %C1 = fcmp ugt <4 x float> splat (float +qnan), splat (float +qnan)
  store <4 x i1> %C1, ptr %A2, align 1
  store <4 x i1> %C1, ptr poison, align 1
  store <4 x i1> %C1, ptr %A31, align 1
  br label %BB1

SW_C15:                                           ; preds = %BB6
  %B10 = add i128 -170141183460469231731687303715884105728, 0
  %C23 = fcmp oeq bfloat +inf, 1.000000e+00
  store i128 %B10, ptr poison, align 4
  store i1 %C23, ptr @G.12, align 1
  ret i32 42

SW_C16:                                           ; preds = %BB6
  br label %BB1

SW_C17:                                           ; preds = %BB6
  %B7 = srem <2 x i64> splat (i64 1), splat (i64 42)
  store <2 x i64> %B7, ptr @G.28, align 16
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
  %B8 = lshr i16 %L7, %B20
  store i16 %B8, ptr %A7, align 2
  br label %BB6

SW_D12:                                           ; preds = %SW_C5
  %C16 = fcmp ugt bfloat 4.200000e+01, 9.183550e-41
  store i1 %C16, ptr @G.22, align 1
  store i1 %C16, ptr %A32, align 1
  br label %BB8

SW_C18:                                           ; preds = %SW_C5
  %G26 = getelementptr double, ptr %A28, i8 127
  store ptr %G26, ptr @G.35, align 8
  br label %BB8

SW_C19:                                           ; preds = %SW_C19, %SW_C5
  %L24 = load i1, ptr %A23, align 1
  store i1 %L24, ptr @G.5, align 1
  br i1 %L24, label %SW_C19, label %BB8

SW_C20:                                           ; preds = %SW_C5
  ret i32 %LGV11

SW_C21:                                           ; preds = %SW_C5
  ret i32 %0

SW_C22:                                           ; preds = %SW_C5
  br label %BB8

SW_D3:                                            ; preds = %BB24, %BB11
  %L29 = load i1, ptr %A28, align 1
  br i1 %L29, label %T25, label %F26

BB24:                                             ; preds = %F26, %T25
  br i1 %L29, label %SW_D3, label %BB2

SW_C23:                                           ; preds = %BB11
  %C22 = fcmp ult double %a, %a
  %L12 = load i1, ptr %A11, align 1
  store i1 %L12, ptr @G.21, align 1
  store i1 %C22, ptr %A19, align 1
  store i1 %C22, ptr %A3, align 1
  br i1 %L12, label %T8, label %F9

BB7:                                              ; preds = %F9, %T8
  br label %BB2

SW_C24:                                           ; preds = %BB11
  ret i32 %0

SW_D4:                                            ; preds = %SW_D
  %LGV6 = load bfloat, ptr @G.29, align 2
  %C14 = fcmp ord bfloat +inf, %LGV6
  store i1 %C14, ptr @G.30, align 1
  store i1 %C14, ptr @G.12, align 1
  br label %BB3

SW_C25:                                           ; preds = %SW_D
  %LGV17 = load float, ptr @G.24, align 4
  %C18 = fcmp oeq float +qnan, %LGV17
  %G = getelementptr ptr, ptr %A11, i32 %0
  store ptr %G, ptr %A9, align 8
  store i1 %C18, ptr %G, align 1
  store ptr %G, ptr %A32, align 8
  br i1 %C, label %T5, label %F6

BB4:                                              ; preds = %T5
  %L15 = load i64, ptr %A14, align 4
  store i64 %L15, ptr @G.10, align 4
  switch i64 %L15, label %SW_D16 [
    i64 -5679752071606956654, label %SW_C29
  ]

BB13:                                             ; preds = %SW_C29
  store i1 %C18, ptr @G.15, align 1
  br label %BB3

T5:                                               ; preds = %SW_C25
  %C8 = icmp ugt <2 x i64> splat (i64 -1), splat (i64 1)
  store <2 x i1> %C8, ptr @G.27, align 1
  br label %BB4

F6:                                               ; preds = %SW_C25
  ret i32 42

T8:                                               ; preds = %SW_C23
  br label %BB7

F9:                                               ; preds = %SW_C23
  %B16 = ashr <4 x i32> %B11, %I
  store <4 x i32> %B16, ptr %A17, align 16
  br label %BB7

T10:                                              ; preds = %BB8
  %LGV31 = load double, ptr @G.31, align 8
  %C17 = icmp ne i128 -170141183460469231731687303715884105728, -170141183460469231731687303715884105728
  store i1 %C17, ptr %A18, align 1
  %B32 = fmul double %a, %LGV31
  store double %B32, ptr poison, align 8
  br label %BB9

F11:                                              ; preds = %F11, %BB8
  br i1 %LGV14, label %F11, label %BB9

SW_D18:                                           ; preds = %BB14
  br label %BB11

SW_C26:                                           ; preds = %BB14
  br label %BB11

SW_C27:                                           ; preds = %BB14
  %B5 = udiv i1 %C35, false
  store i1 %B5, ptr %A18, align 1
  ret i32 %LGV1

SW_D17:                                           ; preds = %SW_D17, %BB18
  %L30 = load i1, ptr %A29, align 1
  store i1 %L30, ptr %A3, align 1
  br i1 %L30, label %SW_D17, label %BB12

SW_C28:                                           ; preds = %BB18
  %B29 = xor i1 %B14, %C21
  store i1 %B29, ptr %A30, align 1
  br label %BB12

SW_D16:                                           ; preds = %BB4
  ret i32 0

SW_C29:                                           ; preds = %BB4
  br label %BB13

SW_D19:                                           ; preds = %BB10
  br label %BB14

SW_C30:                                           ; preds = %BB10
  br label %BB14

SW_C31:                                           ; preds = %BB10
  br label %BB14

SW_C32:                                           ; preds = %SW_C32, %BB10
  %L38 = load i1, ptr %A37, align 1
  store i1 %L38, ptr @G.22, align 1
  br i1 %L38, label %BB14, label %SW_C32

SW_C33:                                           ; preds = %SW_C33, %BB10
  %L40 = load i1, ptr %A39, align 1
  store i1 %L40, ptr poison, align 1
  br i1 %L40, label %SW_C33, label %BB14

SW_C34:                                           ; preds = %SW_C34, %BB10
  %L42 = load i1, ptr %A41, align 1
  br i1 %L42, label %BB14, label %SW_C34

T25:                                              ; preds = %T25, %SW_D3
  %LGV30 = load i1, ptr @G.5, align 1
  store i1 %LGV30, ptr @G, align 1
  br i1 %C, label %BB24, label %T25

F26:                                              ; preds = %SW_D3
  br label %BB24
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
  %A19 = alloca i1, align 1
  store i1 false, ptr %A19, align 1
  %A15 = alloca i1, align 1
  store i1 false, ptr %A15, align 1
  %A7 = alloca i64, align 8
  store i64 1, ptr %A7, align 4
  %LGV = load double, ptr @G.33, align 8
  %A20 = alloca i1, align 1
  store i1 poison, ptr %A20, align 1
  %A14 = alloca i1, align 1
  %L5 = load i1, ptr %A14, align 1
  %G6 = getelementptr i8, ptr %A14, i1 %L5
  store i1 poison, ptr %A14, align 1
  %A8 = alloca i1, align 1
  %L16 = load half, ptr %A8, align 2
  %L9 = load i128, ptr %A8, align 4
  store i1 poison, ptr %A8, align 1
  %B11 = frem double %a, %LGV
  %A2 = alloca i1, align 1
  store i1 poison, ptr %A2, align 1
  %G10 = getelementptr double, ptr %A2, i128 %L9
  %L3 = load i128, ptr %G10, align 4
  %G4 = getelementptr ptr, ptr %A14, i128 %L3
  %A5 = alloca i1, align 1
  %L7 = load double, ptr %A5, align 8
  %C8 = fcmp uno double %a, %L7
  store i1 poison, ptr %A5, align 1
  %C17 = fcmp ogt half 6.550400e+04, %L16
  %A3 = alloca i1, align 1
  %G18 = getelementptr ptr, ptr %A5, i1 %C8
  %L1 = load double, ptr %A3, align 8
  store i1 poison, ptr %A3, align 1
  %G = getelementptr ptr, ptr %A5, i64 -1
  %A = alloca i1, align 1
  store i1 false, ptr %G10, align 1
  %C = fcmp true double %a, 4.940660e-324
  %C3 = fcmp ole double %a, %L1
  store i1 %C3, ptr %G18, align 1
  store i1 %C8, ptr %G, align 1
  %B12 = mul i1 %C, %C3
  store ptr %G4, ptr %A5, align 8
  store i1 %C17, ptr @G.5, align 1
  store ptr %G4, ptr %A, align 8
  br i1 %C, label %T, label %F

BB:                                               ; preds = %F, %T
  %1 = phi i1 [ %C8, %F ], [ %C8, %T ]
  %C2 = fcmp oeq float f0x7F7FFFFF, 4.200000e+01
  %B = fdiv double %a, %a
  %C10 = fcmp ueq double %a, %B11
  %B6 = fdiv double %a, +inf
  store double %B, ptr @G.8, align 8
  %G13 = getelementptr half, ptr %G6, i1 %C17
  store i1 %C10, ptr %A8, align 1
  %2 = fptoui double %B6 to i8
  %B8 = sub <2 x i64> splat (i64 -9223372036854775808), splat (i64 1)
  store i1 %C2, ptr %A3, align 1
  store <2 x i64> %B8, ptr poison, align 16
  store i1 %C, ptr %G, align 1
  %G2 = getelementptr i1, ptr %A5, i8 42
  %L6 = load i64, ptr %G2, align 4
  %L13 = load i64, ptr %G2, align 4
  %L10 = load double, ptr %G2, align 8
  %L4 = load i64, ptr %G2, align 4
  store ptr %G2, ptr @G.23, align 8
  %L11 = load i64, ptr %G2, align 4
  %L14 = load i1, ptr %G2, align 1
  %C15 = icmp eq i1 %B12, %L14
  %C12 = icmp sgt i64 %L11, %L4
  %C21 = icmp sle i1 %C12, %C
  store i1 %1, ptr %G2, align 1
  %L2 = load double, ptr %G2, align 8
  %C13 = icmp eq i1 %C15, %C2
  store i1 %C15, ptr %A8, align 1
  %L8 = load i64, ptr %A7, align 4
  switch i64 %L8, label %SW_D [
    i64 -8995818083097761179, label %SW_C
    i64 -7134640783940951925, label %SW_C9
    i64 524274986061890933, label %SW_C10
    i64 -2645407086121834234, label %SW_C11
    i64 7904180639719975419, label %SW_C12
    i64 2062881325714786987, label %SW_C13
  ]

BB1:                                              ; preds = %SW_C13, %SW_C12, %SW_C11, %SW_C10, %SW_C, %SW_D
  %C11 = fcmp olt double %L2, %L10
  %B14 = ashr i64 %L11, %L13
  store i1 %C12, ptr @G, align 1
  store i64 %B14, ptr %A8, align 4
  %C6 = fcmp false double %a, %L2
  store i1 %C6, ptr %A8, align 1
  store i1 %C11, ptr %A8, align 1
  store i1 %C13, ptr %A20, align 1
  store ptr %G13, ptr %G2, align 8
  store i1 %C21, ptr %A20, align 1
  ret i8 %2

T:                                                ; preds = %T, %0
  %LGV19 = load half, ptr @G.34, align 2
  %L = load i1, ptr %A, align 1
  %C16 = fcmp ueq double %a, 4.200000e+01
  %B4 = shl i1 %L, %L
  %B1 = or i1 %L, %C
  %C9 = icmp eq i1 %L, %C
  store i1 %B4, ptr %A5, align 1
  %B15 = xor i1 %C9, %C9
  %G8 = getelementptr i128, ptr %A2, i1 %C3
  %C4 = fcmp oeq double %a, %L1
  %C5 = icmp slt i1 %L, %L
  store i1 %C5, ptr %A2, align 1
  store i1 %C9, ptr poison, align 1
  %B17 = or i1 %C8, %C16
  %C20 = fcmp ueq half %L16, %LGV19
  store i1 %C16, ptr %G6, align 1
  store i1 %B15, ptr @G.15, align 1
  store i1 %B15, ptr @G.12, align 1
  %C19 = fcmp ult double %a, +qnan
  store ptr %G8, ptr %A14, align 8
  store i1 %C19, ptr %A20, align 1
  store i1 %C4, ptr @G.6, align 1
  store i1 %C20, ptr @G.6, align 1
  br i1 %B1, label %T, label %BB

F:                                                ; preds = %0
  %C7 = fcmp ole float 1.401300e-45, 1.000000e+00
  %LGV15 = load <4 x i32>, ptr @G.25, align 16
  %C1 = fcmp oeq double +qnan, +inf
  store i1 %C7, ptr poison, align 1
  %B13 = lshr i1 %C1, %C8
  store i1 %C1, ptr %A2, align 1
  %B3 = sdiv i1 %C1, true
  store i1 %B3, ptr @G.22, align 1
  %B18 = shl i1 %B3, %B3
  %B5 = or i1 %C, %C3
  %B7 = srem i1 %B5, false
  %B10 = and i1 %B3, %B3
  %B2 = srem <4 x i32> zeroinitializer, splat (i32 42)
  store <4 x i32> %B2, ptr poison, align 16
  store i1 %B7, ptr @G, align 1
  %B9 = lshr <4 x i32> %B2, %B2
  %B16 = and <4 x i32> %B9, %LGV15
  store i1 %B10, ptr %A8, align 1
  store <4 x i32> %B9, ptr @G.14, align 16
  store <4 x i32> %B16, ptr %A8, align 16
  store i1 %B13, ptr poison, align 1
  store i1 %C1, ptr %A14, align 1
  store i1 %B18, ptr poison, align 1
  store <4 x i32> %B9, ptr poison, align 16
  br label %BB

SW_D:                                             ; preds = %SW_D, %BB
  br i1 %C12, label %SW_D, label %BB1

SW_C:                                             ; preds = %BB
  br label %BB1

SW_C9:                                            ; preds = %BB
  ret i8 %2

SW_C10:                                           ; preds = %BB
  br label %BB1

SW_C11:                                           ; preds = %BB
  br label %BB1

SW_C12:                                           ; preds = %SW_C12, %BB
  %L17 = load i1, ptr %A15, align 1
  br i1 %L17, label %BB1, label %SW_C12

SW_C13:                                           ; preds = %SW_C13, %BB
  %LGV18 = load i1, ptr @G.5, align 1
  %L20 = load i1, ptr %A19, align 1
  br i1 %L20, label %BB1, label %SW_C13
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
