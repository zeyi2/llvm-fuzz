; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zicond,+zbs,+xtheadba,+zve64d,+zfhmin,+m,+zcb,+f -O1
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
@G.21 = global i8 127
@G.22 = global ptr poison
@G.23 = global i8 42
@G.24 = global float 4.200000e+01
@G.25 = global i128 1
@G.26 = global i32 1
@G.27 = global i32 1
@G.28 = global i32 42
@G.29 = global float 1.000000e+00
@G.30 = global ptr poison
@G.31 = global half 0.000000e+00
@G.32 = global i1 false
@G.33 = global <2 x i64> zeroinitializer
@G.34 = global half 0.000000e+00
@G.35 = global i1 false
@G.36 = global double 1.000000e+00
@G.37 = global bfloat 3.389530e+38
@G.38 = global double 0.000000e+00
@G.39 = global i64 4294967296
@G.40 = global double 1.000000e+00
@G.41 = global i8 -1
@G.42 = global i8 127
@G.43 = global <4 x i1> splat (i1 true)
@G.44 = global <2 x i64> splat (i64 -1)
@G.45 = global i128 18446744073709551616
@G.46 = global half +qnan
@G.47 = global <4 x i1> zeroinitializer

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
  %A61 = alloca i1, align 1
  store i1 false, ptr %A61, align 1
  %A58 = alloca i1, align 1
  store i1 true, ptr %A58, align 1
  %A56 = alloca i1, align 1
  store i1 true, ptr %A56, align 1
  %A54 = alloca i1, align 1
  store i1 true, ptr %A54, align 1
  %A24 = alloca float, align 4
  store float poison, ptr %A24, align 4
  %A13 = alloca <4 x i1>, align 1
  store <4 x i1> poison, ptr %A13, align 1
  %A12 = alloca <4 x i1>, align 1
  store <4 x i1> poison, ptr %A12, align 1
  %A11 = alloca i1, align 1
  store i1 poison, ptr %A11, align 1
  %A19 = alloca <4 x i1>, align 1
  store <4 x i1> poison, ptr %A19, align 1
  %A8 = alloca ptr, align 8
  store ptr poison, ptr %A8, align 8
  %A4 = alloca i64, align 8
  store i64 -1, ptr %A4, align 4
  %A17 = alloca i8, align 1
  store i8 42, ptr %A17, align 1
  %A40 = alloca ptr, align 8
  store ptr poison, ptr %A40, align 8
  %A37 = alloca i1, align 1
  store i1 true, ptr %A37, align 1
  %A18 = alloca i64, align 8
  store i64 -9223372036854775808, ptr %A18, align 4
  %A16 = alloca float, align 4
  store float poison, ptr %A16, align 4
  %A36 = alloca i1, align 1
  store i1 false, ptr %A36, align 1
  %A3 = alloca i1, align 1
  store i1 false, ptr %A3, align 1
  %A9 = alloca i16, align 2
  store i16 32767, ptr %A9, align 2
  %A5 = alloca i32, align 4
  store i32 poison, ptr %A5, align 4
  %A23 = alloca i1, align 1
  store i1 true, ptr %A23, align 1
  %A7 = alloca i1, align 1
  %L18 = load i8, ptr %A17, align 1
  switch i8 %L18, label %SW_D19 [
    i8 8, label %SW_C36
    i8 93, label %SW_C37
    i8 72, label %SW_C38
    i8 -98, label %SW_C39
    i8 126, label %SW_C40
  ]

BB14:                                             ; preds = %SW_C40, %SW_C39, %SW_C38, %SW_C37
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
  store double %LGV2, ptr @G.40, align 8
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

BB:                                               ; preds = %SW_C6, %BB2, %SW_C4, %SW_C3, %BB5, %SW_D
  %1 = phi <4 x i32> [ zeroinitializer, %SW_C6 ], [ %LGV, %BB2 ], [ splat (i32 1), %SW_C4 ], [ splat (i32 42), %SW_C3 ], [ %LGV, %BB5 ], [ splat (i32 -1), %SW_D ]
  store <4 x i32> %1, ptr @G.17, align 16
  %C7 = fcmp ugt double %a, %LGV2
  store i1 %C7, ptr %A7, align 1
  store i1 %C7, ptr %A19, align 1
  ret i32 %0

SW_D:                                             ; preds = %BB14
  %C3 = fcmp false double %a, %LGV2
  store i1 %C3, ptr @G.6, align 1
  store i1 %C3, ptr @G.15, align 1
  br label %BB

SW_C:                                             ; preds = %BB14
  %LGV21 = load double, ptr @G.40, align 8
  %G18 = getelementptr ptr, ptr %A11, i8 %L18
  %L7 = load i16, ptr %G18, align 2
  %C22 = fcmp ult double %a, %LGV21
  store i16 %L7, ptr %G18, align 2
  store i1 %C22, ptr %A15, align 1
  switch i16 %L7, label %SW_D8 [
    i16 10452, label %SW_C10
  ]

BB5:                                              ; preds = %BB17
  %2 = phi bfloat [ %LGV8, %BB17 ]
  store bfloat %2, ptr poison, align 2
  br label %BB

SW_C3:                                            ; preds = %SW_C3, %BB14
  %LGV10 = load i1, ptr @G.6, align 1
  %C15 = icmp ule <4 x i32> %I, %LGV
  %B = shl i32 %LGV1, 42
  store i32 %B, ptr %A1, align 4
  store <4 x i1> %C15, ptr %A19, align 1
  store <4 x i1> %C15, ptr @G.43, align 1
  br i1 %LGV10, label %SW_C3, label %BB

SW_C4:                                            ; preds = %BB14
  br label %BB

SW_C5:                                            ; preds = %BB14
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
  %3 = phi i8 [ -128, %SW_C22 ], [ -1, %SW_C19 ], [ 42, %SW_C18 ], [ %L, %SW_D12 ]
  %LGV15 = load i32, ptr @G.26, align 4
  %L4 = load i1, ptr %A3, align 1
  %B16 = sub i32 %0, %LGV15
  store i32 %B16, ptr poison, align 4
  store i8 %3, ptr %A15, align 1
  switch i1 %L4, label %SW_D5 [
    i1 true, label %SW_C31
    i1 false, label %SW_C32
  ]

BB2:                                              ; preds = %SW_C32, %SW_C31, %SW_D5
  br label %BB

SW_C6:                                            ; preds = %SW_C6, %BB14
  %LGV23 = load i1, ptr @G.32, align 1
  %B24 = and i1 false, %LGV23
  %G = getelementptr ptr, ptr %A6, i8 42
  store ptr %G, ptr %A40, align 8
  store ptr %G, ptr @G.22, align 8
  br i1 %B24, label %BB, label %SW_C6

SW_C7:                                            ; preds = %BB14
  %LGV3 = load i16, ptr @G.11, align 2
  %C4 = icmp slt i16 1, %LGV3
  %B2 = ashr i1 %C4, %C4
  store i1 %C4, ptr %A1, align 1
  store i1 %B2, ptr @G.5, align 1
  store i1 %B2, ptr %A11, align 1
  ret i32 %0

SW_C8:                                            ; preds = %BB14
  %LGV12 = load i32, ptr @G.7, align 4
  %C11 = icmp ult i32 %LGV12, %0
  store i1 %C11, ptr %A6, align 1
  ret i32 %LGV12

SW_C9:                                            ; preds = %BB14
  %4 = phi i64 [ 4294967296, %BB14 ]
  %G3 = getelementptr i64, ptr %A, i128 0
  store i64 %4, ptr poison, align 4
  store ptr %G3, ptr %A8, align 8
  store ptr %G3, ptr %A11, align 8
  ret i32 %0

SW_D8:                                            ; preds = %SW_C
  %LGV4 = load <4 x i32>, ptr @G.20, align 16
  %LGV9 = load i1, ptr @G.6, align 1
  %C2 = icmp uge i1 %LGV9, true
  %L11 = load i1, ptr %A10, align 1
  store i1 %C2, ptr poison, align 1
  %B5 = mul <4 x i32> %LGV4, splat (i32 42)
  store i1 %C2, ptr %A11, align 1
  store <4 x i32> %LGV4, ptr %A15, align 16
  %G26 = getelementptr double, ptr %A8, i1 %C2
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

BB1:                                              ; preds = %SW_C17, %BB19, %SW_C14, %SW_C13, %SW_C12, %BB18
  %B4 = shl i1 %L11, %C5
  store i1 %B4, ptr @G, align 1
  %L19 = load i64, ptr %A18, align 4
  %C13 = icmp ugt i64 %L19, -9223372036854775808
  store i1 %B4, ptr @G.32, align 1
  store i1 %C13, ptr %A15, align 1
  switch i64 %L19, label %SW_D20 [
    i64 1581051455189596680, label %SW_C33
    i64 4632288139062980271, label %SW_C34
    i64 -1318661977619291936, label %SW_C35
  ]

BB17:                                             ; preds = %SW_C35, %SW_C34, %SW_D20
  %LGV8 = load bfloat, ptr %G26, align 2
  br label %BB5

SW_C10:                                           ; preds = %SW_C
  %C19 = fcmp olt double %a, %a
  store i1 %C19, ptr @G.12, align 1
  store i1 %C19, ptr @G, align 1
  ret i32 %LGV1

SW_D2:                                            ; preds = %BB18, %BB6
  %B14 = udiv i1 %C5, %LGV9
  store i1 %B14, ptr %A15, align 1
  br i1 %C, label %T, label %F

BB18:                                             ; preds = %T
  %LGV13 = load <2 x i64>, ptr @G.16, align 16
  %LGV20 = load i128, ptr @G.13, align 4
  %B15 = sub <2 x i64> zeroinitializer, %LGV13
  %C21 = icmp sge i128 42, %LGV20
  store i1 %C21, ptr %A6, align 1
  store <2 x i64> %B15, ptr @G.16, align 16
  store <2 x i64> %LGV13, ptr @G.44, align 16
  br i1 %C10, label %SW_D2, label %BB1

SW_C11:                                           ; preds = %BB6
  ret i32 42

SW_C12:                                           ; preds = %BB6
  br label %BB1

SW_C13:                                           ; preds = %BB6
  %B17 = xor <2 x i64> zeroinitializer, splat (i64 42)
  store <2 x i64> %B17, ptr %A7, align 16
  store <2 x i64> %B17, ptr @G.33, align 16
  br label %BB1

SW_C14:                                           ; preds = %BB6
  %C1 = fcmp ugt <4 x float> splat (float +qnan), splat (float +qnan)
  store <4 x i1> %C1, ptr %A2, align 1
  store <4 x i1> %C1, ptr poison, align 1
  store <4 x i1> %C1, ptr %A12, align 1
  br label %BB1

SW_C15:                                           ; preds = %BB6
  %LGV6 = load i128, ptr @G.25, align 4
  %C12 = icmp sle i128 42, %LGV6
  %L37 = load i1, ptr %A36, align 1
  store i1 %C12, ptr @G.5, align 1
  store i128 %LGV6, ptr @G.45, align 4
  br i1 %L37, label %T34, label %F35

BB33:                                             ; preds = %F35, %T34
  %LGV16 = load i16, ptr @G.19, align 2
  switch i16 %L7, label %SW_D17 [
    i16 -1404, label %SW_C54
    i16 -8286, label %SW_C55
    i16 -11568, label %SW_C56
    i16 -15141, label %SW_C57
    i16 13127, label %SW_C58
    i16 -20162, label %SW_C59
    i16 -21978, label %SW_C60
  ]

BB12:                                             ; preds = %SW_C60, %SW_C59, %SW_C57, %SW_C56, %SW_C55, %SW_C54, %SW_D17
  ret i32 42

SW_C16:                                           ; preds = %BB6
  switch i32 %LGV1, label %SW_D25 [
    i32 1024595475, label %SW_C47
    i32 900378893, label %SW_C48
    i32 -14294240, label %SW_C49
    i32 490428871, label %SW_C50
    i32 -1773810971, label %SW_C51
    i32 665948479, label %SW_C52
    i32 1274737991, label %SW_C53
  ]

BB19:                                             ; preds = %SW_C53, %SW_C52, %SW_C51, %SW_C50, %SW_C49, %SW_C47, %SW_D25
  br label %BB1

SW_C17:                                           ; preds = %BB6
  %LGV7 = load half, ptr @G.31, align 2
  %B9 = fmul half 4.200000e+01, %LGV7
  store half %B9, ptr @G.31, align 2
  store half %LGV7, ptr @G.34, align 2
  store half %B9, ptr @G.46, align 2
  br label %BB1

T:                                                ; preds = %SW_D2
  %C10 = icmp sgt i32 1, %0
  %LGV5 = load i8, ptr @G.21, align 1
  %B6 = mul i8 16, %LGV5
  %C6 = fcmp oeq double %a, %LGV2
  store i1 %C6, ptr %A7, align 1
  store i1 %C6, ptr %A5, align 1
  store i8 %B6, ptr poison, align 1
  store i8 %LGV5, ptr poison, align 1
  store i8 %B6, ptr %A15, align 1
  br label %BB18

F:                                                ; preds = %SW_D2
  ret i32 42

T7:                                               ; preds = %SW_D8
  br label %BB6

F8:                                               ; preds = %SW_D8
  %B8 = lshr i16 %L7, %L7
  store i16 %B8, ptr %A7, align 2
  br label %BB6

SW_D12:                                           ; preds = %SW_C5
  %C14 = fcmp true double %a, 0.000000e+00
  store i1 %C14, ptr @G.12, align 1
  br label %BB8

SW_C18:                                           ; preds = %SW_C5
  %C49 = icmp ugt i8 %L18, %L
  store i1 %C49, ptr @G.6, align 1
  store i1 %C49, ptr %A15, align 1
  br label %BB8

SW_C19:                                           ; preds = %SW_C19, %SW_C5
  %L24 = load i1, ptr %A23, align 1
  store i1 %L24, ptr @G.5, align 1
  store i1 %L24, ptr %A36, align 1
  br i1 %L24, label %SW_C19, label %BB8

SW_C20:                                           ; preds = %SW_C5
  ret i32 %0

SW_C21:                                           ; preds = %SW_C5
  %LGV14 = load float, ptr @G.24, align 4
  %L10 = load i16, ptr %A9, align 2
  store float %LGV14, ptr %A12, align 4
  store i16 %L10, ptr %A15, align 2
  switch i16 %L10, label %SW_D11 [
    i16 -3673, label %SW_C23
    i16 -3690, label %SW_C24
    i16 7073, label %SW_C25
    i16 13884, label %SW_C26
    i16 -25047, label %SW_C27
    i16 -8853, label %SW_C28
    i16 -12234, label %SW_C29
    i16 -27460, label %SW_C30
  ]

BB7:                                              ; preds = %SW_C28, %SW_C27, %SW_C26, %SW_C25, %SW_C23
  ret i32 %0

SW_C22:                                           ; preds = %SW_C5
  br label %BB8

SW_D11:                                           ; preds = %SW_C21
  %L5 = load i64, ptr %A4, align 4
  store i64 %L5, ptr poison, align 4
  store i64 %L5, ptr poison, align 4
  %C18 = icmp uge i32 65536, 0
  store i1 %C18, ptr %A24, align 1
  switch i64 %L5, label %SW_D6 [
    i64 -1083045252348249506, label %SW_C41
    i64 3624135497904628216, label %SW_C42
    i64 -7457821782069388352, label %SW_C43
    i64 -66283312800780942, label %SW_C44
    i64 8303794073463517663, label %SW_C45
    i64 8468146989261065969, label %SW_C46
  ]

BB3:                                              ; preds = %SW_C46, %SW_C43, %SW_C41
  %B52 = sub i32 -1, 42
  store i32 %B52, ptr @G.28, align 4
  store i32 %B52, ptr poison, align 4
  ret i32 42

SW_C23:                                           ; preds = %SW_C21
  %5 = phi float [ %LGV14, %SW_C21 ]
  store float %5, ptr %A16, align 4
  br label %BB7

SW_C24:                                           ; preds = %SW_C21
  %B19 = urem i128 42, 18446744073709551616
  store i128 %B19, ptr poison, align 4
  ret i32 %LGV11

SW_C25:                                           ; preds = %SW_C21
  %B1 = fdiv float 1.401300e-45, +qnan
  store float %B1, ptr poison, align 4
  store float %B1, ptr %A24, align 4
  %C8 = fcmp ugt double %a, +inf
  store i1 %C8, ptr poison, align 1
  br label %BB7

SW_C26:                                           ; preds = %SW_C21
  br label %BB7

SW_C27:                                           ; preds = %SW_C21
  br label %BB7

SW_C28:                                           ; preds = %SW_C21
  br label %BB7

SW_C29:                                           ; preds = %SW_C21
  ret i32 %LGV11

SW_C30:                                           ; preds = %SW_C21
  ret i32 %LGV11

SW_D5:                                            ; preds = %BB8
  %B10 = srem i32 %LGV15, 2147483647
  store i32 %B10, ptr %A15, align 4
  br label %BB2

SW_C31:                                           ; preds = %BB8
  br label %BB2

SW_C32:                                           ; preds = %SW_C32, %BB8
  %B18 = fmul bfloat +qnan, 9.183550e-41
  store bfloat %B18, ptr poison, align 2
  br i1 %C, label %SW_C32, label %BB2

T34:                                              ; preds = %SW_C15
  %LGV53 = load float, ptr @G.29, align 4
  %C54 = fcmp true float 0.000000e+00, %LGV53
  store i1 %C54, ptr poison, align 1
  store float %LGV53, ptr poison, align 4
  br label %BB33

F35:                                              ; preds = %SW_C15
  %G17 = getelementptr i1, ptr %A5, i8 127
  store ptr %G17, ptr poison, align 8
  br label %BB33

SW_D20:                                           ; preds = %SW_D20, %BB1
  br i1 %C13, label %SW_D20, label %BB17

SW_C33:                                           ; preds = %BB1
  %B11 = sub i64 0, %L19
  store i64 %B11, ptr %A58, align 4
  ret i32 1

SW_C34:                                           ; preds = %BB1
  br label %BB17

SW_C35:                                           ; preds = %SW_C35, %BB1
  br i1 %B4, label %BB17, label %SW_C35

SW_D19:                                           ; preds = %start
  %C17 = fcmp une double %a, %a
  store i1 %C17, ptr @G.6, align 1
  ret i32 -1

SW_C36:                                           ; preds = %start
  %G57 = getelementptr double, ptr %A40, i64 -1
  store ptr %G57, ptr @G.30, align 8
  ret i32 -2147483648

SW_C37:                                           ; preds = %start
  %LGV18 = load i64, ptr @G.39, align 4
  %G19 = getelementptr double, ptr %A19, i64 %LGV18
  store ptr %G19, ptr poison, align 8
  br label %BB14

SW_C38:                                           ; preds = %start
  %C9 = fcmp ord <4 x float> splat (float +qnan), splat (float 1.000000e+00)
  store <4 x i1> %C9, ptr %A13, align 1
  store <4 x i1> %C9, ptr @G.47, align 1
  br label %BB14

SW_C39:                                           ; preds = %start
  br label %BB14

SW_C40:                                           ; preds = %start
  br label %BB14

SW_D6:                                            ; preds = %SW_D11
  ret i32 %LGV1

SW_C41:                                           ; preds = %SW_C41, %SW_D11
  %B3 = ashr i1 true, %C
  store i1 %B3, ptr poison, align 1
  br i1 %B3, label %SW_C41, label %BB3

SW_C42:                                           ; preds = %SW_D11
  %B26 = fsub double %a, 4.200000e+01
  %LGV47 = load i32, ptr @G.27, align 4
  store double %B26, ptr %A19, align 8
  store i32 %LGV47, ptr @G.28, align 4
  ret i32 %LGV47

SW_C43:                                           ; preds = %SW_D11
  br label %BB3

SW_C44:                                           ; preds = %SW_D11
  ret i32 %LGV11

SW_C45:                                           ; preds = %SW_D11
  ret i32 -1

SW_C46:                                           ; preds = %SW_D11
  br label %BB3

SW_D25:                                           ; preds = %SW_C16
  br label %BB19

SW_C47:                                           ; preds = %SW_C16
  br label %BB19

SW_C48:                                           ; preds = %SW_C16
  ret i32 2147483647

SW_C49:                                           ; preds = %SW_C49, %SW_C16
  %L55 = load i1, ptr %A54, align 1
  br i1 %L55, label %BB19, label %SW_C49

SW_C50:                                           ; preds = %SW_C50, %SW_C16
  %L57 = load i1, ptr %A56, align 1
  br i1 %L57, label %SW_C50, label %BB19

SW_C51:                                           ; preds = %SW_C16
  br label %BB19

SW_C52:                                           ; preds = %SW_C52, %SW_C16
  %L59 = load i1, ptr %A58, align 1
  br i1 %L59, label %SW_C52, label %BB19

SW_C53:                                           ; preds = %SW_C16
  br label %BB19

SW_D17:                                           ; preds = %BB33
  br label %BB12

SW_C54:                                           ; preds = %SW_C54, %BB33
  br i1 %C, label %BB12, label %SW_C54

SW_C55:                                           ; preds = %SW_C55, %BB33
  br i1 %C22, label %SW_C55, label %BB12

SW_C56:                                           ; preds = %BB33
  br label %BB12

SW_C57:                                           ; preds = %BB33
  br label %BB12

SW_C58:                                           ; preds = %BB33
  ret i32 42

SW_C59:                                           ; preds = %BB33
  br label %BB12

SW_C60:                                           ; preds = %SW_C60, %BB33
  %L62 = load i1, ptr %A61, align 1
  br i1 %L62, label %BB12, label %SW_C60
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
  %A33 = alloca i1, align 1
  store i1 false, ptr %A33, align 1
  %A28 = alloca i1, align 1
  store i1 true, ptr %A28, align 1
  %A19 = alloca i8, align 1
  store i8 poison, ptr %A19, align 1
  %A17 = alloca double, align 8
  store double poison, ptr %A17, align 8
  %A25 = alloca i1, align 1
  store i1 false, ptr %A25, align 1
  %A18 = alloca i1, align 1
  store i1 false, ptr %A18, align 1
  %A16 = alloca i1, align 1
  store i1 true, ptr %A16, align 1
  %A15 = alloca ptr, align 8
  store ptr poison, ptr %A15, align 8
  %A14 = alloca i1, align 1
  store i1 false, ptr %A14, align 1
  %A8 = alloca i1, align 1
  store i1 poison, ptr %A8, align 1
  %A13 = alloca i1, align 1
  store i1 poison, ptr %A13, align 1
  %A6 = alloca i32, align 4
  store i32 1, ptr %A6, align 4
  %A2 = alloca i1, align 1
  store i1 true, ptr %A2, align 1
  %LGV = load i8, ptr @G.23, align 1
  %C5 = icmp ugt i8 42, %LGV
  %C = fcmp true double %a, 4.940660e-324
  %A = alloca i1, align 1
  %L3 = load i16, ptr %A, align 2
  store i1 false, ptr %A, align 1
  %A3 = alloca i1, align 1
  %A5 = alloca i1, align 1
  %L7 = load double, ptr %A5, align 8
  %G4 = getelementptr i16, ptr %A5, i16 %L3
  store i1 poison, ptr %A3, align 1
  store i1 poison, ptr %A5, align 1
  %C19 = icmp ne i64 42, 0
  %C8 = fcmp uno double %a, %L7
  %L1 = load double, ptr %A3, align 8
  %C3 = fcmp ole double %a, %L1
  %G = getelementptr ptr, ptr %A5, i64 -1
  store i1 %C8, ptr %G, align 1
  store i1 %C3, ptr poison, align 1
  store ptr %G4, ptr %G, align 8
  store i8 %LGV, ptr %A5, align 1
  br i1 %C, label %T, label %F

BB:                                               ; preds = %BB1, %T
  %B = fdiv double %a, %a
  %C21 = fcmp uno double %B, +inf
  %G5 = getelementptr double, ptr %G, i16 %L3
  store i1 %C, ptr %G, align 1
  %B3 = frem double %B, %L1
  store double %B, ptr @G.8, align 8
  %B6 = fdiv double %a, +inf
  %C2 = fcmp oeq float f0x7F7FFFFF, 4.200000e+01
  %1 = fptoui double %B6 to i8
  %L8 = load i32, ptr %A6, align 4
  %B26 = shl i8 %1, %1
  %B13 = fmul double %a, %a
  store double %B13, ptr @G.36, align 8
  store i1 %C21, ptr %G5, align 1
  store i8 %B26, ptr poison, align 1
  switch i32 %L8, label %SW_D9 [
    i32 -14745244, label %SW_C10
    i32 -1072081534, label %SW_C11
    i32 64460970, label %SW_C12
    i32 -1256766069, label %SW_C13
    i32 -1506169593, label %SW_C14
  ]

BB2:                                              ; preds = %SW_C14, %SW_C13, %SW_C11, %SW_C10
  store i1 %C2, ptr %A3, align 1
  store ptr %G5, ptr @G.22, align 8
  %B14 = fsub double %L7, %a
  store double %B3, ptr %A, align 8
  store double %B14, ptr %A17, align 8
  ret i8 %1

T:                                                ; preds = %T, %0
  %L = load i1, ptr %A, align 1
  %C9 = fcmp ole double %a, %L1
  %B9 = lshr i32 -1, -2147483648
  %C4 = fcmp oge double %a, %a
  %G1 = getelementptr i16, ptr %A, i1 %C
  %L5 = load float, ptr %G1, align 4
  %L2 = load float, ptr %G1, align 4
  %B1 = or i1 %L, %C
  store i1 %C5, ptr %A5, align 1
  store i1 %C4, ptr @G.5, align 1
  store ptr %G1, ptr poison, align 8
  %B11 = fdiv float %L2, %L5
  store i32 %B9, ptr %G1, align 4
  store i1 %C9, ptr %A8, align 1
  store float %B11, ptr %A15, align 4
  br i1 %B1, label %T, label %BB

F:                                                ; preds = %0
  %B2 = srem <4 x i32> zeroinitializer, splat (i32 42)
  %B5 = or i1 %C, %C3
  %B8 = udiv <4 x i32> %B2, %B2
  %C1 = fcmp olt double %a, 4.200000e+01
  store <4 x i32> %B2, ptr poison, align 16
  %B10 = urem <4 x i32> %B8, splat (i32 -2147483648)
  store i1 %B5, ptr @G, align 1
  store i1 %C1, ptr @G.15, align 1
  %L4 = load i1, ptr %A2, align 1
  store <4 x i32> %B8, ptr @G.20, align 16
  store <4 x i32> %B10, ptr %A6, align 16
  %B12 = fdiv double %a, %L7
  store double %B12, ptr @G.8, align 8
  store <4 x i32> %B2, ptr %A14, align 16
  store i1 %C1, ptr %A18, align 1
  switch i1 %L4, label %SW_D [
    i1 false, label %SW_C
    i1 true, label %SW_C5
  ]

BB1:                                              ; preds = %SW_C5, %BB10, %BB11
  br label %BB

SW_D:                                             ; preds = %F
  %LGV3 = load double, ptr @G.38, align 8
  switch i16 %L3, label %SW_D12 [
    i16 32492, label %SW_C15
    i16 28722, label %SW_C16
    i16 -21017, label %SW_C17
    i16 3480, label %SW_C18
    i16 22118, label %SW_C19
    i16 549, label %SW_C20
    i16 -17184, label %SW_C21
  ]

BB11:                                             ; preds = %SW_C18, %SW_C17, %SW_C16
  %C10 = fcmp false double %L7, %LGV3
  store i1 %C10, ptr poison, align 1
  br label %BB1

SW_C:                                             ; preds = %F
  %L15 = load i1, ptr %A14, align 1
  store i1 %L15, ptr poison, align 1
  %E = extractelement <8 x i8> zeroinitializer, i8 0
  %L17 = load i1, ptr %A16, align 1
  store i8 %E, ptr %A18, align 1
  br i1 %L17, label %T14, label %F15

BB13:                                             ; preds = %F15, %T14
  %B15 = urem i8 %E, %E
  store i8 %E, ptr %A15, align 1
  store i8 %B15, ptr %A19, align 1
  br i1 %L15, label %T11, label %F12

BB10:                                             ; preds = %F12, %T11
  %B23 = and i1 %L15, %C
  %G13 = getelementptr ptr, ptr %A14, i1 false
  store ptr %G13, ptr %A14, align 8
  store i1 %B23, ptr %A18, align 1
  br label %BB1

SW_C5:                                            ; preds = %F
  %C6 = fcmp false double %a, +qnan
  %B4 = udiv i64 0, 42
  store i64 %B4, ptr %A2, align 4
  %C12 = fcmp ord double %a, %a
  store i1 %C6, ptr %A2, align 1
  store i1 %C12, ptr %A13, align 1
  br label %BB1

SW_D9:                                            ; preds = %BB
  %G2 = getelementptr i64, ptr %A15, i32 %L8
  %B7 = sdiv i1 %C3, false
  store i1 %B7, ptr poison, align 1
  store i1 %B7, ptr poison, align 1
  %B18 = add <2 x i64> splat (i64 1), splat (i64 42)
  %B19 = xor i8 %1, 42
  store <2 x i64> %B18, ptr @G.33, align 16
  store i8 %B19, ptr poison, align 1
  store i1 %B7, ptr %A18, align 1
  store ptr %G2, ptr @G.22, align 8
  ret i8 0

SW_C10:                                           ; preds = %BB
  br label %BB2

SW_C11:                                           ; preds = %BB
  %LGV20 = load i1, ptr @G.35, align 1
  %C7 = icmp uge i64 4294967296, 4294967296
  store i1 %C19, ptr %A8, align 1
  store i1 %C7, ptr poison, align 1
  %B21 = ashr i1 %C7, %LGV20
  store i1 %B21, ptr @G.32, align 1
  br label %BB2

SW_C12:                                           ; preds = %BB
  store i8 %1, ptr @G.21, align 1
  ret i8 %1

SW_C13:                                           ; preds = %BB
  %C11 = fcmp ult double %a, 1.000000e+00
  store i1 %C11, ptr @G.32, align 1
  br label %BB2

SW_C14:                                           ; preds = %BB
  %2 = phi <2 x i64> [ zeroinitializer, %BB ]
  store <2 x i64> %2, ptr poison, align 16
  br label %BB2

T11:                                              ; preds = %BB13
  br label %BB10

F12:                                              ; preds = %BB13
  br label %BB10

T14:                                              ; preds = %T14, %SW_C
  %L19 = load i1, ptr %A18, align 1
  %C20 = icmp ult i1 %L15, %L19
  store i1 %L19, ptr @G.15, align 1
  store i1 %C20, ptr %A18, align 1
  br i1 %L19, label %BB13, label %T14

F15:                                              ; preds = %SW_C
  br label %BB13

SW_D12:                                           ; preds = %SW_D
  %LGV22 = load i8, ptr @G.41, align 1
  %L29 = load i1, ptr %A28, align 1
  switch i1 %L29, label %SW_D30 [
    i1 true, label %SW_C31
    i1 false, label %SW_C32
  ]

BB27:                                             ; preds = %SW_C31, %SW_D30
  ret i8 %LGV22

SW_C15:                                           ; preds = %SW_D
  %LGV23 = load i8, ptr @G.42, align 1
  ret i8 %LGV23

SW_C16:                                           ; preds = %SW_D
  br label %BB11

SW_C17:                                           ; preds = %SW_C17, %SW_D
  %L26 = load i1, ptr %A25, align 1
  br i1 %L26, label %SW_C17, label %BB11

SW_C18:                                           ; preds = %SW_C18, %SW_D
  br i1 %L4, label %SW_C18, label %BB11

SW_C19:                                           ; preds = %SW_D
  ret i8 127

SW_C20:                                           ; preds = %SW_D
  ret i8 %LGV

SW_C21:                                           ; preds = %SW_D
  ret i8 1

SW_D30:                                           ; preds = %SW_D12
  br label %BB27

SW_C31:                                           ; preds = %SW_C31, %SW_D12
  %L34 = load i1, ptr %A33, align 1
  br i1 %L34, label %SW_C31, label %BB27

SW_C32:                                           ; preds = %SW_D12
  ret i8 -128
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
