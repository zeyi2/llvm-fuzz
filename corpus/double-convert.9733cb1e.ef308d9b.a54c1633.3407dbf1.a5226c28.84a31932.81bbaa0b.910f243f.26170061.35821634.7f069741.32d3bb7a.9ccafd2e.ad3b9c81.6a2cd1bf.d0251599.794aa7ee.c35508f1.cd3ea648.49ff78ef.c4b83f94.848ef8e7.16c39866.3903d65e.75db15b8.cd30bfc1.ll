; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+f,+zfh,+zvfh,+zbkb,+xtheadba,+zba -O3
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
@G.20 = global <4 x i32> splat (i32 2147483647)
@G.21 = global double 4.940660e-324
@G.22 = global double +inf
@G.23 = global i8 -1
@G.24 = global i1 true
@G.25 = global i64 0
@G.26 = global ptr poison
@G.27 = global i128 42
@G.28 = global float +qnan
@G.29 = global i1 true
@G.30 = global i32 2147483647
@G.31 = global ptr poison
@G.32 = global i32 65536
@G.33 = global i8 42
@G.34 = global ptr poison
@G.35 = global double 4.200000e+01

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
  %A18 = alloca i128, align 8
  store i128 1, ptr %A18, align 4
  %A12 = alloca <8 x i8>, align 8
  store <8 x i8> poison, ptr %A12, align 8
  %A46 = alloca i1, align 1
  store i1 true, ptr %A46, align 1
  %A33 = alloca i1, align 1
  store i1 poison, ptr %A33, align 1
  %A29 = alloca i1, align 1
  store i1 true, ptr %A29, align 1
  %A17 = alloca i16, align 2
  store i16 poison, ptr %A17, align 2
  %A25 = alloca double, align 8
  store double poison, ptr %A25, align 8
  %A14 = alloca i1, align 1
  store i1 true, ptr %A14, align 1
  %A37 = alloca i1, align 1
  store i1 true, ptr %A37, align 1
  %C24 = fcmp ult double %a, %a
  %A9 = alloca i16, align 2
  store i16 1, ptr %A9, align 2
  %A8 = alloca i1, align 1
  store i1 true, ptr %A8, align 1
  %A34 = alloca i1, align 1
  store i1 true, ptr %A34, align 1
  %A4 = alloca i8, align 1
  store i8 -1, ptr %A4, align 1
  %A11 = alloca i64, align 8
  %L16 = load i32, ptr %A11, align 4
  store i64 1, ptr %A11, align 4
  %A3 = alloca <2 x i64>, align 16
  store <2 x i64> poison, ptr %A3, align 16
  %A5 = alloca i32, align 4
  store i32 poison, ptr %A5, align 4
  %B27 = fmul double %a, %a
  %A23 = alloca i1, align 1
  store i1 true, ptr %A23, align 1
  %A7 = alloca i1, align 1
  store i1 poison, ptr %A7, align 1
  switch i32 %L16, label %SW_D17 [
    i32 1543873848, label %SW_C37
    i32 -2121917408, label %SW_C38
    i32 975220157, label %SW_C39
    i32 1049457937, label %SW_C40
    i32 -1695169915, label %SW_C41
    i32 1949418271, label %SW_C42
    i32 -620908445, label %SW_C43
  ]

BB12:                                             ; preds = %SW_C43, %SW_C42, %SW_C41, %SW_C39, %SW_C38, %SW_C37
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
  %C = fcmp une double %a, %B27
  store <4 x i32> poison, ptr %A2, align 16
  br i1 %C24, label %T26, label %F27

BB25:                                             ; preds = %F27, %T26
  %LGV1 = load i32, ptr @G.3, align 4
  %LGV = load <4 x i32>, ptr @G.2, align 16
  %0 = tail call i32 @llvm.fptoui.sat.i32.f64(double %a)
  %I = insertelement <4 x i32> %LGV, i32 %LGV1, i1 false
  store <4 x i32> %I, ptr %A, align 16
  store i1 %C, ptr @G.5, align 1
  store i1 %C24, ptr @G, align 1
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

BB:                                               ; preds = %SW_C6, %BB8, %BB9, %SW_C3, %BB5, %SW_D, %BB
  %1 = phi <4 x i32> [ zeroinitializer, %SW_C6 ], [ %LGV, %BB8 ], [ splat (i32 1), %BB9 ], [ splat (i32 42), %SW_C3 ], [ %LGV, %BB5 ], [ splat (i32 -1), %SW_D ], [ poison, %BB ]
  store <4 x i32> %1, ptr @G.17, align 16
  %C7 = fcmp ugt double %a, %LGV2
  br i1 %C7, label %BB, label %BB3

BB3:                                              ; preds = %BB
  store i1 %C7, ptr %A7, align 1
  ret i32 %0

SW_D:                                             ; preds = %BB25
  %C3 = fcmp false double %a, %LGV2
  store i1 %C3, ptr @G.6, align 1
  store i1 %C3, ptr @G.15, align 1
  br label %BB

SW_C:                                             ; preds = %BB25
  %L7 = load i16, ptr %A6, align 2
  %G = getelementptr i16, ptr %A1, i1 true
  store i16 %L7, ptr @G.19, align 2
  store ptr %G, ptr %A11, align 8
  switch i16 %L7, label %SW_D8 [
    i16 10452, label %SW_C10
  ]

BB5:                                              ; preds = %BB1
  %E = extractelement <4 x i32> %B5, i32 %LGV1
  store i32 %E, ptr @G.30, align 4
  br label %BB

SW_C3:                                            ; preds = %SW_C3, %BB25
  %LGV10 = load i1, ptr @G.6, align 1
  %B = shl i32 %LGV1, 42
  store i32 %B, ptr %A1, align 4
  store i1 %LGV10, ptr %A5, align 1
  %C8 = fcmp ugt double %a, +qnan
  br i1 %C8, label %SW_C3, label %BB

SW_C4:                                            ; preds = %BB25
  %C20 = fcmp ord double %a, %a
  %L12 = load i64, ptr %A11, align 4
  store i1 %C20, ptr @G, align 1
  switch i64 %L12, label %SW_D13 [
    i64 3261910579327728080, label %SW_C23
    i64 1192388343366084496, label %SW_C24
    i64 8251095907565395487, label %SW_C25
    i64 2428393398204751156, label %SW_C26
    i64 -2164958913345992321, label %SW_C27
  ]

BB9:                                              ; preds = %BB17, %SW_C25, %SW_C24, %SW_D13
  br label %BB

SW_C5:                                            ; preds = %BB25
  %LGV21 = load i128, ptr @G.27, align 4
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
  %C28 = icmp sgt i32 %LGV11, %0
  %C10 = fcmp one float +qnan, 1.000000e+00
  store i1 %C10, ptr @G.6, align 1
  store i1 %C28, ptr %A25, align 1
  br label %BB

SW_C6:                                            ; preds = %SW_C6, %BB25
  %C9 = fcmp one double %a, f0x7FEFFFFFFFFFFFFF
  br i1 %C9, label %BB, label %SW_C6

SW_C7:                                            ; preds = %BB25
  %C12 = fcmp uno double %a, %a
  %LGV3 = load i16, ptr @G.11, align 2
  %C4 = icmp slt i16 1, %LGV3
  store i1 %C4, ptr %A1, align 1
  store i1 %C4, ptr @G.5, align 1
  store i1 %C12, ptr @G.24, align 1
  ret i32 %0

SW_C8:                                            ; preds = %BB25
  %LGV12 = load i32, ptr @G.7, align 4
  %C11 = icmp ult i32 %LGV12, %0
  %S = shufflevector <8 x i8> splat (i8 42), <8 x i8> splat (i8 1), <8 x i32> poison
  store i1 %C11, ptr %A6, align 1
  store <8 x i8> %S, ptr %A12, align 8
  ret i32 %LGV12

SW_C9:                                            ; preds = %BB25
  ret i32 %0

SW_D8:                                            ; preds = %SW_C
  %B29 = ashr <4 x i32> splat (i32 -1), splat (i32 1)
  %B9 = srem <4 x i32> %B29, %I
  %B19 = sdiv i1 true, false
  %LGV4 = load <4 x i32>, ptr @G.20, align 16
  %LGV9 = load i1, ptr @G.6, align 1
  %C2 = icmp uge i1 %LGV9, true
  %L11 = load i1, ptr %A10, align 1
  store i1 %C2, ptr poison, align 1
  %B5 = mul <4 x i32> %LGV4, splat (i32 42)
  store <4 x i32> %B29, ptr %A11, align 16
  store <4 x i32> %B9, ptr @G.2, align 16
  br i1 %L11, label %T7, label %F8

BB6:                                              ; preds = %F8, %T7
  %C5 = icmp ugt i16 %L7, -1
  %LGV22 = load <4 x i32>, ptr @G.14, align 16
  %B23 = mul <4 x i32> %LGV22, %LGV
  store <4 x i32> %B23, ptr @G.14, align 16
  store i1 %C5, ptr %A2, align 1
  store <4 x i32> %B5, ptr %A5, align 16
  switch i32 %LGV1, label %SW_D2 [
    i32 -1511306095, label %SW_C11
    i32 1535392864, label %SW_C12
    i32 -808852141, label %SW_C13
    i32 430897025, label %SW_C14
    i32 1292181252, label %SW_C15
    i32 1602174823, label %SW_C16
    i32 -1816059589, label %SW_C17
  ]

BB1:                                              ; preds = %SW_C17, %SW_C16, %SW_C14, %SW_C13, %SW_C12, %BB10
  %B4 = shl i1 %L11, %C5
  store i1 %B4, ptr @G, align 1
  br label %BB5

SW_C10:                                           ; preds = %SW_C
  %C19 = fcmp olt double %a, %a
  store i1 %C19, ptr @G.12, align 1
  store i1 %C19, ptr @G, align 1
  ret i32 %LGV1

SW_D2:                                            ; preds = %BB10, %BB6
  %B14 = udiv i1 %C5, %LGV9
  %G6 = getelementptr i1, ptr %A15, i1 %B14
  store i1 %B14, ptr %G6, align 1
  %L5 = load i8, ptr %A4, align 1
  switch i8 %L5, label %SW_D6 [
    i8 -118, label %SW_C28
    i8 -92, label %SW_C29
    i8 102, label %SW_C30
    i8 -20, label %SW_C31
    i8 31, label %SW_C32
  ]

BB2:                                              ; preds = %SW_C32, %SW_C31, %SW_C30, %SW_C29, %SW_D6
  %L15 = load i1, ptr %A14, align 1
  br i1 %L15, label %T12, label %F13

BB11:                                             ; preds = %T12
  br i1 %L11, label %T, label %F

BB18:                                             ; preds = %T
  %LGV13 = load <2 x i64>, ptr @G.16, align 16
  %C13 = fcmp ult double %a, f0x7FEFFFFFFFFFFFFF
  %LGV20 = load i128, ptr @G.13, align 4
  br i1 %C13, label %T11, label %F12

BB10:                                             ; preds = %F12, %T11
  %B15 = sub <2 x i64> zeroinitializer, %LGV13
  %C21 = icmp sge i128 42, %LGV20
  %C16 = fcmp ole double %a, %LGV2
  store i1 %C21, ptr %A6, align 1
  store <2 x i64> %B15, ptr @G.16, align 16
  store <2 x i64> %LGV13, ptr %A3, align 16
  store i1 %C16, ptr poison, align 1
  br i1 %C, label %SW_D2, label %BB1

SW_C11:                                           ; preds = %BB6
  %B6 = fmul double %a, %LGV2
  store double %B6, ptr %A3, align 8
  ret i32 42

SW_C12:                                           ; preds = %BB6
  %C22 = fcmp olt double %a, %LGV2
  store i1 %C22, ptr poison, align 1
  br label %BB1

SW_C13:                                           ; preds = %BB6
  %B17 = xor <2 x i64> zeroinitializer, splat (i64 42)
  store <2 x i64> %B17, ptr %A7, align 16
  store <2 x i64> %B17, ptr %A3, align 16
  br label %BB1

SW_C14:                                           ; preds = %BB6
  %C1 = fcmp ugt <4 x float> splat (float +qnan), splat (float +qnan)
  store <4 x i1> %C1, ptr %A2, align 1
  store <4 x i1> %C1, ptr poison, align 1
  br label %BB1

SW_C15:                                           ; preds = %BB6
  ret i32 42

SW_C16:                                           ; preds = %BB6
  %C15 = icmp sgt <4 x i32> zeroinitializer, %LGV4
  store <4 x i1> %C15, ptr %G, align 1
  br label %BB1

SW_C17:                                           ; preds = %BB6
  br label %BB1

T:                                                ; preds = %BB11
  %B7 = fsub double %a, 0.000000e+00
  store i1 %B14, ptr %A7, align 1
  store i1 %B19, ptr %A5, align 1
  store double %B7, ptr %A3, align 8
  br label %BB18

F:                                                ; preds = %BB11
  ret i32 42

T7:                                               ; preds = %SW_D8
  %LGV7 = load double, ptr @G.35, align 8
  %C27 = fcmp uno double %a, %LGV7
  store i1 %C27, ptr @G.12, align 1
  br label %BB6

F8:                                               ; preds = %SW_D8
  %B8 = lshr i16 %L7, %L7
  store i16 %B8, ptr %A7, align 2
  br label %BB6

SW_D12:                                           ; preds = %SW_C5
  %C54 = icmp sle i16 1, 0
  %B37 = urem <8 x i8> splat (i8 127), splat (i8 16)
  store <8 x i8> %B37, ptr %A8, align 8
  store i1 %C54, ptr %A18, align 1
  br label %BB8

SW_C18:                                           ; preds = %SW_C5
  %2 = phi i128 [ %LGV21, %SW_C5 ]
  store i128 %2, ptr %A17, align 4
  br label %BB8

SW_C19:                                           ; preds = %SW_C19, %SW_C5
  %L24 = load i1, ptr %A23, align 1
  store i1 %L24, ptr @G.5, align 1
  br i1 %L24, label %SW_C19, label %BB8

SW_C20:                                           ; preds = %SW_C5
  %G30 = getelementptr double, ptr %A15, i128 0
  store ptr %G30, ptr @G.26, align 8
  ret i32 %0

SW_C21:                                           ; preds = %SW_C5
  %L10 = load i16, ptr %A9, align 2
  switch i16 %L10, label %SW_D11 [
    i16 10078, label %SW_C35
    i16 3496, label %SW_C36
  ]

BB7:                                              ; preds = %SW_C36, %SW_D11
  %B16 = urem i16 %L10, 0
  store i16 %B16, ptr %A17, align 2
  ret i32 %0

SW_C22:                                           ; preds = %SW_C5
  %C18 = fcmp ule double %a, 4.200000e+01
  store i1 %C18, ptr poison, align 1
  br label %BB8

SW_D13:                                           ; preds = %SW_C4
  %G16 = getelementptr double, ptr %A2, i16 0
  store ptr %G16, ptr @G.31, align 8
  br label %BB9

SW_C23:                                           ; preds = %SW_C4
  ret i32 -1

SW_C24:                                           ; preds = %SW_C4
  br label %BB9

SW_C25:                                           ; preds = %SW_C4
  %B10 = ashr i64 0, %L12
  store i64 %B10, ptr %A11, align 4
  br label %BB9

SW_C26:                                           ; preds = %SW_C4
  %L19 = load i128, ptr %A18, align 4
  switch i128 %L19, label %SW_D20 [
    i128 10194380215112116215, label %SW_C44
    i128 10654684041965628608, label %SW_C45
    i128 11095979475488856070, label %SW_C46
    i128 2413457925587593138, label %SW_C47
    i128 13563337020929866128, label %SW_C48
    i128 13368278026270543302, label %SW_C49
    i128 4571777688698773284, label %SW_C50
  ]

BB17:                                             ; preds = %SW_C49, %SW_C47, %SW_C45, %SW_C44
  br label %BB9

SW_C27:                                           ; preds = %SW_C4
  %L9 = load i1, ptr %A8, align 1
  switch i1 %L9, label %SW_D10 [
    i1 false, label %SW_C33
    i1 true, label %SW_C34
  ]

BB4:                                              ; preds = %SW_C34, %SW_C33, %SW_D10
  %B30 = udiv i64 %L12, 42
  store i64 %B30, ptr %A11, align 4
  ret i32 %LGV1

T11:                                              ; preds = %BB18
  %LGV14 = load double, ptr @G.22, align 8
  %C17 = fcmp oeq double %LGV14, %a
  store i1 %C17, ptr @G.15, align 1
  br label %BB10

F12:                                              ; preds = %BB18
  %G56 = getelementptr i16, ptr %A2, i1 false
  store ptr %G56, ptr poison, align 8
  br label %BB10

SW_D6:                                            ; preds = %SW_D2
  %C25 = fcmp ole double %a, %a
  store i1 %C25, ptr @G, align 1
  br label %BB2

SW_C28:                                           ; preds = %SW_D2
  %LGV6 = load i64, ptr @G.25, align 4
  %B11 = ashr i64 0, %LGV6
  store i64 %B11, ptr @G.10, align 4
  ret i32 -2147483648

SW_C29:                                           ; preds = %SW_C29, %SW_D2
  %C32 = fcmp ogt double %a, %B27
  %C26 = fcmp one double %a, %a
  store i1 %C32, ptr %A33, align 1
  br i1 %C26, label %SW_C29, label %BB2

SW_C30:                                           ; preds = %SW_D2
  br label %BB2

SW_C31:                                           ; preds = %SW_C31, %SW_D2
  br i1 %C5, label %SW_C31, label %BB2

SW_C32:                                           ; preds = %SW_C32, %SW_D2
  %G19 = getelementptr <4 x i32>, ptr %A4, i1 %C5
  store ptr %G19, ptr %G, align 8
  br i1 %LGV9, label %BB2, label %SW_C32

SW_D10:                                           ; preds = %SW_C27
  br label %BB4

SW_C33:                                           ; preds = %SW_C27
  br label %BB4

SW_C34:                                           ; preds = %SW_C27
  %LGV5 = load float, ptr @G.28, align 4
  %C14 = fcmp ule float f0x7F7FFFFF, %LGV5
  %C6 = icmp ule i64 %L12, %L12
  store i1 %C6, ptr @G, align 1
  %B24 = frem double %a, %a
  store double %B24, ptr %A25, align 8
  store i1 %C14, ptr %A17, align 1
  br label %BB4

SW_D11:                                           ; preds = %SW_C21
  br label %BB7

SW_C35:                                           ; preds = %SW_C21
  ret i32 %LGV11

SW_C36:                                           ; preds = %SW_C36, %SW_C21
  %L38 = load i1, ptr %A37, align 1
  br i1 %L38, label %BB7, label %SW_C36

T12:                                              ; preds = %BB2
  br label %BB11

F13:                                              ; preds = %BB2
  %C23 = icmp ugt <4 x i32> splat (i32 -2147483648), splat (i32 -1)
  store <4 x i1> %C23, ptr @G.1, align 1
  ret i32 %LGV1

T26:                                              ; preds = %BB12
  br label %BB25

F27:                                              ; preds = %F27, %BB12
  %L30 = load i1, ptr %A29, align 1
  br i1 %L30, label %BB25, label %F27

SW_D17:                                           ; preds = %start
  ret i32 %L16

SW_C37:                                           ; preds = %SW_C37, %start
  br i1 %C24, label %SW_C37, label %BB12

SW_C38:                                           ; preds = %SW_C38, %start
  %LGV45 = load i1, ptr @G.29, align 1
  br i1 %LGV45, label %BB12, label %SW_C38

SW_C39:                                           ; preds = %SW_C39, %start
  %L47 = load i1, ptr %A46, align 1
  br i1 %L47, label %SW_C39, label %BB12

SW_C40:                                           ; preds = %start
  ret i32 %L16

SW_C41:                                           ; preds = %start
  br label %BB12

SW_C42:                                           ; preds = %start
  br label %BB12

SW_C43:                                           ; preds = %start
  br label %BB12

SW_D20:                                           ; preds = %SW_C26
  ret i32 -1

SW_C44:                                           ; preds = %SW_C44, %SW_C26
  br i1 %C24, label %BB17, label %SW_C44

SW_C45:                                           ; preds = %SW_C26
  br label %BB17

SW_C46:                                           ; preds = %SW_C26
  ret i32 0

SW_C47:                                           ; preds = %SW_C26
  br label %BB17

SW_C48:                                           ; preds = %SW_C26
  ret i32 65536

SW_C49:                                           ; preds = %SW_C26
  %G1 = getelementptr i128, ptr %A2, i1 %C
  store ptr %G1, ptr @G.34, align 8
  br label %BB17

SW_C50:                                           ; preds = %SW_C26
  %LGV53 = load i32, ptr @G.32, align 4
  ret i32 %LGV53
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
  %A35 = alloca i1, align 1
  store i1 false, ptr %A35, align 1
  %A25 = alloca i1, align 1
  store i1 false, ptr %A25, align 1
  %A23 = alloca i1, align 1
  store i1 false, ptr %A23, align 1
  %A21 = alloca i1, align 1
  store i1 false, ptr %A21, align 1
  %A13 = alloca i64, align 8
  store i64 0, ptr %A13, align 4
  %A17 = alloca <4 x i32>, align 16
  store <4 x i32> poison, ptr %A17, align 16
  %C38 = fcmp ueq double 0.000000e+00, %a
  %A16 = alloca double, align 8
  store double poison, ptr %A16, align 8
  %A14 = alloca double, align 8
  store double poison, ptr %A14, align 8
  %B11 = lshr i16 0, 42
  %A11 = alloca half, align 2
  store half poison, ptr %A11, align 2
  %A4 = alloca ptr, align 8
  store ptr poison, ptr %A4, align 8
  %A8 = alloca ptr, align 8
  store ptr poison, ptr %A8, align 8
  %C = fcmp true double %a, 4.940660e-324
  %A = alloca i1, align 1
  %L12 = load double, ptr %A, align 8
  %L3 = load i16, ptr %A, align 2
  store i1 false, ptr %A, align 1
  %A3 = alloca i1, align 1
  %A5 = alloca i1, align 1
  %L7 = load double, ptr %A5, align 8
  %G1 = getelementptr i1, ptr %A, i16 %L3
  %G4 = getelementptr i16, ptr %A5, i16 %L3
  %G9 = getelementptr <4 x float>, ptr %G1, i1 %C
  %B8 = fdiv double %a, %L7
  store i1 poison, ptr %A3, align 1
  store i1 poison, ptr %G9, align 1
  %C8 = fcmp uno double %a, %B8
  %C9 = fcmp ole double +inf, %B8
  %L1 = load double, ptr %A3, align 8
  %C3 = fcmp ole double %a, %L1
  %G = getelementptr ptr, ptr %A5, i64 -1
  %B13 = fsub double %a, %L12
  store i1 %C8, ptr %G, align 1
  store i1 %C3, ptr %G, align 1
  store ptr %G4, ptr %G, align 8
  store i16 %B11, ptr @G.19, align 2
  store double %B13, ptr %A14, align 8
  store i1 %C9, ptr @G.6, align 1
  store i1 %C38, ptr @G.5, align 1
  br i1 %C, label %T, label %F

BB:                                               ; preds = %BB1, %T
  %G15 = getelementptr double, ptr %G4, i16 %L3
  %B9 = and i1 false, %C8
  %B = fdiv double %a, %a
  store i1 %C, ptr %G, align 1
  store double %B, ptr @G.8, align 8
  %C4 = fcmp uno double %B, %L7
  %B6 = fdiv double %a, +inf
  %C6 = fcmp ugt double %B6, %a
  %1 = fptoui double %B6 to i8
  store i1 %C4, ptr %A3, align 1
  store i1 %C6, ptr @G.15, align 1
  store i1 %B9, ptr %A8, align 1
  store ptr %G15, ptr %A14, align 8
  ret i8 %1

T:                                                ; preds = %T, %0
  %G7 = getelementptr i32, ptr %A, i1 false
  %L2 = load double, ptr %G7, align 8
  %G10 = getelementptr ptr, ptr %G7, i16 %B11
  %C12 = fcmp ord double %L1, 0.000000e+00
  %G2 = getelementptr double, ptr %G7, i16 %L3
  %L = load i1, ptr %A, align 1
  %B4 = shl i1 %L, %L
  %B3 = fsub double %a, %L2
  %B1 = or i1 %L, %C
  store i1 %B4, ptr %A5, align 1
  store ptr %G1, ptr %A8, align 8
  %C7 = icmp sge i1 %C12, %C
  %C10 = fcmp olt double %a, 4.940660e-324
  store i1 %C10, ptr poison, align 1
  store i1 %C12, ptr %A8, align 1
  store double %B3, ptr @G.21, align 8
  store i1 %C7, ptr %A8, align 1
  store ptr %G2, ptr %A4, align 8
  store ptr %G10, ptr %A14, align 8
  store double %B3, ptr poison, align 8
  br i1 %B1, label %T, label %BB

F:                                                ; preds = %0
  %B2 = srem <4 x i32> zeroinitializer, splat (i32 42)
  %B16 = udiv <4 x i32> %B2, %B2
  %C2 = icmp uge i1 %C8, false
  %B5 = or i1 %C, %C2
  store <4 x i32> %B16, ptr %A17, align 16
  store <4 x i32> %B16, ptr %A35, align 16
  br i1 %C3, label %T2, label %F3

BB1:                                              ; preds = %F3
  %C1 = fcmp olt double %a, 4.200000e+01
  store <4 x i32> %B2, ptr poison, align 16
  %B14 = mul i1 %C1, false
  store i1 %B5, ptr @G, align 1
  %B7 = or i1 %C11, false
  store i1 %C1, ptr @G.15, align 1
  %B15 = fadd double %a, 0.000000e+00
  store i1 %B7, ptr poison, align 1
  store i1 %B14, ptr @G.6, align 1
  store double %B15, ptr %A16, align 8
  br label %BB

T2:                                               ; preds = %F
  %L14 = load i64, ptr %A13, align 4
  switch i64 %L14, label %SW_D [
    i64 6507331330269728765, label %SW_C
    i64 -3811052727952232866, label %SW_C15
    i64 4053459052152231867, label %SW_C16
    i64 6038751177882790090, label %SW_C17
    i64 -6963043461571318953, label %SW_C18
    i64 -3499414072011453489, label %SW_C19
    i64 8659919558049456929, label %SW_C20
  ]

BB12:                                             ; preds = %BB2, %SW_C19, %SW_C18, %SW_C16, %SW_C15, %BB18, %SW_D
  %LGV4 = load i8, ptr @G.23, align 1
  %C5 = fcmp true double %a, +qnan
  %B12 = fdiv bfloat 4.200000e+01, 9.183550e-41
  store bfloat %B12, ptr poison, align 2
  store i1 %C5, ptr @G.6, align 1
  ret i8 %LGV4

F3:                                               ; preds = %F
  %C11 = fcmp false double %a, 0.000000e+00
  %B10 = frem half +qnan, 4.200000e+01
  store half %B10, ptr %A11, align 2
  br label %BB1

SW_D:                                             ; preds = %SW_D, %T2
  %L22 = load i1, ptr %A21, align 1
  br i1 %L22, label %SW_D, label %BB12

SW_C:                                             ; preds = %T2
  switch i64 %L14, label %SW_D19 [
    i64 -77480649783890496, label %SW_C21
    i64 -7803229290273477633, label %SW_C22
    i64 4359832442787194760, label %SW_C23
    i64 1694079285945012446, label %SW_C24
    i64 3516648698862439098, label %SW_C25
    i64 4417519203544449692, label %SW_C26
    i64 -8729880505689069155, label %SW_C27
    i64 -6734511749834705914, label %SW_C28
  ]

BB18:                                             ; preds = %SW_C27, %SW_C25, %SW_C24, %SW_C22, %SW_C21, %SW_D19
  br label %BB12

SW_C15:                                           ; preds = %SW_C15, %T2
  br i1 %B5, label %BB12, label %SW_C15

SW_C16:                                           ; preds = %SW_C16, %T2
  %L24 = load i1, ptr %A23, align 1
  store i1 %L24, ptr poison, align 1
  br i1 %L24, label %SW_C16, label %BB12

SW_C17:                                           ; preds = %T2
  ret i8 42

SW_C18:                                           ; preds = %SW_C18, %T2
  %L26 = load i1, ptr %A25, align 1
  br i1 %L26, label %SW_C18, label %BB12

SW_C19:                                           ; preds = %T2
  %B17 = udiv i64 9223372036854775807, 42
  store i64 %B17, ptr @G.10, align 4
  br label %BB12

SW_C20:                                           ; preds = %T2
  br i1 %C2, label %T3, label %F4

BB2:                                              ; preds = %F4
  br label %BB12

T3:                                               ; preds = %SW_C20
  %LGV5 = load i8, ptr @G.33, align 1
  ret i8 %LGV5

F4:                                               ; preds = %SW_C20
  br label %BB2

SW_D19:                                           ; preds = %SW_D19, %SW_C
  br i1 %C3, label %BB18, label %SW_D19

SW_C21:                                           ; preds = %SW_C21, %SW_C
  br i1 %C2, label %SW_C21, label %BB18

SW_C22:                                           ; preds = %SW_C
  br label %BB18

SW_C23:                                           ; preds = %SW_C
  %C31 = icmp uge i16 32767, 256
  store i1 %C31, ptr %A25, align 1
  %L36 = load i1, ptr %A35, align 1
  store i1 %L36, ptr @G, align 1
  br i1 %L36, label %T33, label %F34

BB32:                                             ; preds = %F34, %T33
  ret i8 127

SW_C24:                                           ; preds = %SW_C
  br label %BB18

SW_C25:                                           ; preds = %SW_C
  br label %BB18

SW_C26:                                           ; preds = %SW_C
  ret i8 0

SW_C27:                                           ; preds = %SW_C
  br label %BB18

SW_C28:                                           ; preds = %SW_C
  ret i8 16

T33:                                              ; preds = %SW_C23
  br label %BB32

F34:                                              ; preds = %SW_C23
  br label %BB32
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
