; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+f,+zicond,+zfh,+zbs,+xtheadba,+zve64d,+zbb,+a,+zcb,+v -O2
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
@G.27 = global i1 true
@G.28 = global double +inf
@G.29 = global double 0.000000e+00
@G.30 = global i1 false
@G.31 = global i32 -2147483648
@G.32 = global i32 0
@G.33 = global bfloat 0.000000e+00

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
  %A77 = alloca i1, align 1
  store i1 false, ptr %A77, align 1
  %A74 = alloca i1, align 1
  store i1 true, ptr %A74, align 1
  %A72 = alloca i1, align 1
  store i1 false, ptr %A72, align 1
  %A68 = alloca i1, align 1
  store i1 false, ptr %A68, align 1
  %A24 = alloca i64, align 8
  store i64 0, ptr %A24, align 4
  %A76 = alloca i1, align 1
  store i1 true, ptr %A76, align 1
  %A70 = alloca i128, align 8
  store i128 1, ptr %A70, align 4
  %A67 = alloca i1, align 1
  store i1 false, ptr %A67, align 1
  %A63 = alloca i1, align 1
  store i1 false, ptr %A63, align 1
  %A50 = alloca i1, align 1
  store i1 true, ptr %A50, align 1
  %A22 = alloca double, align 8
  store double poison, ptr %A22, align 8
  %A12 = alloca i1, align 1
  store i1 false, ptr %A12, align 1
  %A11 = alloca i1, align 1
  store i1 poison, ptr %A11, align 1
  %A4 = alloca i1, align 1
  store i1 poison, ptr %A4, align 1
  %A8 = alloca i1, align 1
  store i1 true, ptr %A8, align 1
  %A17 = alloca i8, align 1
  %L20 = load double, ptr %A17, align 8
  store i8 42, ptr %A17, align 1
  %A40 = alloca ptr, align 8
  store ptr poison, ptr %A40, align 8
  %A37 = alloca i1, align 1
  %C22 = fcmp ogt double %a, %L20
  store i1 true, ptr %A37, align 1
  %A18 = alloca i64, align 8
  store i64 -9223372036854775808, ptr %A18, align 4
  %A16 = alloca float, align 4
  store float poison, ptr %A16, align 4
  %A36 = alloca i1, align 1
  store i1 %C22, ptr %A36, align 1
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
  %C9 = fcmp true double %a, %L20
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
  store i1 %C9, ptr @G.5, align 1
  store double %LGV2, ptr %A, align 8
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

BB:                                               ; preds = %SW_C6, %BB2, %BB16, %SW_C3, %BB5, %SW_D
  %1 = phi <4 x i32> [ zeroinitializer, %SW_C6 ], [ %LGV, %BB2 ], [ splat (i32 1), %BB16 ], [ splat (i32 42), %SW_C3 ], [ %LGV, %BB5 ], [ splat (i32 -1), %SW_D ]
  store <4 x i32> %1, ptr @G.17, align 16
  %C7 = fcmp ugt double %a, %LGV2
  store i1 %C7, ptr %A7, align 1
  store i1 %C7, ptr %A11, align 1
  ret i32 %0

SW_D:                                             ; preds = %BB14
  %C3 = fcmp false double %a, %LGV2
  store i1 %C3, ptr @G.6, align 1
  %B2 = shl i1 %C22, %C22
  store i1 %C3, ptr @G.15, align 1
  store i1 %B2, ptr %A4, align 1
  br label %BB

SW_C:                                             ; preds = %BB14
  %B9 = and i32 %0, %0
  %L7 = load i16, ptr %A6, align 2
  store i16 %L7, ptr @G.19, align 2
  switch i16 %L7, label %SW_D8 [
    i16 10452, label %SW_C10
  ]

BB5:                                              ; preds = %BB17
  br label %BB

SW_C3:                                            ; preds = %SW_C3, %BB14
  %LGV10 = load i1, ptr @G.6, align 1
  %B = shl i32 %LGV1, 42
  store i32 %B, ptr %A1, align 4
  store i1 %LGV10, ptr %A15, align 1
  br i1 %LGV10, label %SW_C3, label %BB

SW_C4:                                            ; preds = %BB14
  switch i1 %C, label %SW_D17 [
    i1 true, label %SW_C41
    i1 false, label %SW_C42
  ]

BB16:                                             ; preds = %SW_C41, %SW_D17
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
  %2 = phi i8 [ -128, %SW_C22 ], [ -1, %SW_C19 ], [ 42, %SW_C18 ], [ %L, %SW_D12 ]
  %LGV15 = load i32, ptr @G.26, align 4
  %L4 = load i1, ptr %A3, align 1
  %B16 = sub i32 %0, %LGV15
  store i32 %B16, ptr poison, align 4
  store i8 %2, ptr %A15, align 1
  store i1 %L4, ptr %A11, align 1
  switch i1 %L4, label %SW_D5 [
    i1 true, label %SW_C31
    i1 false, label %SW_C32
  ]

BB2:                                              ; preds = %SW_C32, %SW_C31, %SW_D5
  br label %BB

SW_C6:                                            ; preds = %SW_C6, %BB14
  %LGV7 = load i1, ptr @G.27, align 1
  %G = getelementptr ptr, ptr %A6, i8 42
  %L13 = load i64, ptr %G, align 4
  %L1 = load i1, ptr %G, align 1
  %C15 = icmp ult i1 %L1, %LGV7
  store ptr %G, ptr %A40, align 8
  store i1 %C15, ptr @G.12, align 1
  %C17 = icmp ult i64 42, %L13
  br i1 %C17, label %BB, label %SW_C6

SW_C7:                                            ; preds = %BB14
  %LGV3 = load i16, ptr @G.11, align 2
  %C4 = icmp slt i16 1, %LGV3
  store i1 %C4, ptr %A1, align 1
  ret i32 %0

SW_C8:                                            ; preds = %BB14
  %LGV12 = load i32, ptr @G.7, align 4
  %C11 = icmp ult i32 %LGV12, %0
  store i1 %C11, ptr %A6, align 1
  ret i32 %LGV12

SW_C9:                                            ; preds = %BB14
  %3 = phi i64 [ 4294967296, %BB14 ]
  store i64 %3, ptr poison, align 4
  ret i32 %0

SW_D8:                                            ; preds = %SW_C
  %C20 = fcmp ueq double %a, %a
  %B3 = srem <8 x i8> splat (i8 -1), splat (i8 127)
  %LGV4 = load <4 x i32>, ptr @G.20, align 16
  %LGV9 = load i1, ptr @G.6, align 1
  %C2 = icmp uge i1 %LGV9, true
  %L11 = load i1, ptr %A10, align 1
  store i1 %C2, ptr poison, align 1
  %B5 = mul <4 x i32> %LGV4, splat (i32 42)
  store <8 x i8> %B3, ptr %A15, align 8
  store i1 %C20, ptr %A15, align 1
  br i1 %L11, label %T7, label %F8

BB6:                                              ; preds = %F8, %BB12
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

BB1:                                              ; preds = %SW_C17, %BB3, %SW_C14, %SW_C13, %SW_C12, %BB18
  %B4 = shl i1 %L11, %C5
  store i1 %B4, ptr @G, align 1
  %L19 = load i64, ptr %A18, align 4
  %C13 = icmp ugt i64 %L19, -9223372036854775808
  store i64 %L19, ptr %A15, align 4
  switch i64 %L19, label %SW_D20 [
    i64 1581051455189596680, label %SW_C33
    i64 4632288139062980271, label %SW_C34
    i64 -1318661977619291936, label %SW_C35
  ]

BB17:                                             ; preds = %SW_C35, %SW_C34, %SW_D20
  br label %BB5

SW_C10:                                           ; preds = %SW_C
  %C19 = fcmp olt double %a, %a
  store i1 %C19, ptr @G.12, align 1
  store i1 %C19, ptr @G, align 1
  ret i32 %B9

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
  br i1 %C10, label %SW_D2, label %BB1

SW_C11:                                           ; preds = %BB6
  ret i32 42

SW_C12:                                           ; preds = %BB6
  br label %BB1

SW_C13:                                           ; preds = %BB6
  %B17 = xor <2 x i64> zeroinitializer, splat (i64 42)
  store <2 x i64> %B17, ptr %A7, align 16
  br label %BB1

SW_C14:                                           ; preds = %BB6
  %C1 = fcmp ugt <4 x float> splat (float +qnan), splat (float +qnan)
  store <4 x i1> %C1, ptr poison, align 1
  store <4 x i1> %C1, ptr %A2, align 1
  br label %BB1

SW_C15:                                           ; preds = %BB6
  %LGV6 = load i128, ptr @G.25, align 4
  %C12 = icmp sle i128 42, %LGV6
  %L37 = load i1, ptr %A36, align 1
  store i1 %C12, ptr @G.5, align 1
  store i1 %L37, ptr %A15, align 1
  br i1 %L37, label %T34, label %F35

BB33:                                             ; preds = %F35, %T34
  ret i32 42

SW_C16:                                           ; preds = %BB6
  %L9 = load i1, ptr %A8, align 1
  br i1 %L9, label %T4, label %F5

BB3:                                              ; preds = %F5, %T4
  br label %BB1

SW_C17:                                           ; preds = %BB6
  br label %BB1

T:                                                ; preds = %SW_D2
  %C10 = icmp sgt i32 1, %0
  %LGV5 = load i8, ptr @G.21, align 1
  %B6 = mul i8 16, %LGV5
  %C6 = fcmp oeq double %a, %LGV2
  store i1 %C6, ptr %A7, align 1
  store i1 %C6, ptr %A5, align 1
  store i8 %B6, ptr poison, align 1
  br label %BB18

F:                                                ; preds = %SW_D2
  ret i32 42

T7:                                               ; preds = %SW_D8
  switch i1 %C22, label %SW_D13 [
    i1 false, label %SW_C43
    i1 true, label %SW_C44
  ]

BB12:                                             ; preds = %SW_C44, %SW_D13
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
  br label %BB8

SW_C19:                                           ; preds = %SW_C19, %SW_C5
  %C8 = fcmp ugt double %a, %a
  %L24 = load i1, ptr %A23, align 1
  store i1 %L24, ptr @G.5, align 1
  store i1 %C8, ptr %A36, align 1
  br i1 %L24, label %SW_C19, label %BB8

SW_C20:                                           ; preds = %SW_C5
  switch i8 %L, label %SW_D18 [
    i8 12, label %SW_C48
  ]

BB9:                                              ; preds = %SW_C48, %SW_D18
  ret i32 %0

SW_C21:                                           ; preds = %SW_C5
  %LGV14 = load float, ptr @G.24, align 4
  %L10 = load i16, ptr %A9, align 2
  switch i32 %0, label %SW_D24 [
    i32 1413646987, label %SW_C45
    i32 -1193715808, label %SW_C46
    i32 -831726999, label %SW_C47
  ]

BB23:                                             ; preds = %SW_C45, %SW_D24
  store float %LGV14, ptr @G.24, align 4
  %L25 = load i64, ptr %A24, align 4
  switch i64 %L25, label %SW_D26 [
    i64 -5360592455882265227, label %SW_C49
    i64 -3252767628138354416, label %SW_C50
    i64 7404065393590298307, label %SW_C51
    i64 -5957553881742431306, label %SW_C52
    i64 -753178574596857318, label %SW_C53
    i64 -2054252981571212016, label %SW_C62
    i64 -4895853632088502136, label %SW_C63
    i64 5101357876610964200, label %SW_C64
  ]

BB21:                                             ; preds = %SW_C64, %SW_C63, %SW_C62, %SW_C53, %SW_C51, %SW_C49, %SW_D26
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

BB7:                                              ; preds = %SW_C28, %SW_C27, %SW_C26, %SW_C25, %BB4
  ret i32 %0

SW_C22:                                           ; preds = %SW_C5
  br label %BB8

SW_D11:                                           ; preds = %BB21
  ret i32 42

SW_C23:                                           ; preds = %BB21
  %4 = phi float [ %LGV14, %BB21 ]
  store float %4, ptr %A16, align 4
  br i1 %C, label %T5, label %F6

BB4:                                              ; preds = %F6, %T5
  br label %BB7

SW_C24:                                           ; preds = %BB21
  %B19 = urem i128 42, 18446744073709551616
  store i128 %B19, ptr poison, align 4
  ret i32 %LGV11

SW_C25:                                           ; preds = %BB21
  %B1 = fdiv float 1.401300e-45, +qnan
  store float %B1, ptr poison, align 4
  store float %B1, ptr @G.24, align 4
  br label %BB7

SW_C26:                                           ; preds = %BB21
  %B21 = fsub double %a, 1.000000e+00
  store double %B21, ptr %A22, align 8
  br label %BB7

SW_C27:                                           ; preds = %BB21
  %B24 = and i1 %C22, %C22
  store i1 %B24, ptr @G.5, align 1
  br label %BB7

SW_C28:                                           ; preds = %BB21
  br label %BB7

SW_C29:                                           ; preds = %BB21
  ret i32 %LGV11

SW_C30:                                           ; preds = %BB21
  ret i32 %LGV11

SW_D5:                                            ; preds = %BB8
  %C16 = icmp sgt i8 42, -128
  store i1 %C16, ptr %A8, align 1
  br label %BB2

SW_C31:                                           ; preds = %BB8
  br label %BB2

SW_C32:                                           ; preds = %SW_C32, %BB8
  %B18 = fmul bfloat +qnan, 9.183550e-41
  store bfloat %B18, ptr poison, align 2
  br i1 %C, label %SW_C32, label %BB2

T34:                                              ; preds = %SW_C15
  %B20 = lshr <4 x i32> %LGV22, %LGV4
  store <4 x i32> %B20, ptr %A4, align 16
  br label %BB33

F35:                                              ; preds = %SW_C15
  br label %BB33

SW_D20:                                           ; preds = %SW_D20, %BB1
  br i1 %C13, label %SW_D20, label %BB17

SW_C33:                                           ; preds = %BB1
  switch i8 %L, label %SW_D53 [
    i8 -61, label %SW_C54
    i8 -80, label %SW_C55
    i8 115, label %SW_C56
    i8 69, label %SW_C57
    i8 77, label %SW_C58
    i8 -70, label %SW_C59
    i8 79, label %SW_C60
    i8 38, label %SW_C61
  ]

BB52:                                             ; preds = %SW_C60, %SW_C59, %SW_C56, %SW_C54, %SW_D53
  ret i32 1

SW_C34:                                           ; preds = %BB1
  %B44 = udiv i1 false, true
  store i1 %B44, ptr %A17, align 1
  br label %BB17

SW_C35:                                           ; preds = %SW_C35, %BB1
  br i1 %B4, label %BB17, label %SW_C35

SW_D19:                                           ; preds = %start
  ret i32 -1

SW_C36:                                           ; preds = %start
  ret i32 -2147483648

SW_C37:                                           ; preds = %start
  br label %BB14

SW_C38:                                           ; preds = %start
  %G17 = getelementptr <8 x i8>, ptr %A40, i64 4294967296
  store ptr %G17, ptr %A8, align 8
  br label %BB14

SW_C39:                                           ; preds = %start
  br label %BB14

SW_C40:                                           ; preds = %start
  br label %BB14

SW_D17:                                           ; preds = %SW_C4
  br label %BB16

SW_C41:                                           ; preds = %SW_C4
  br label %BB16

SW_C42:                                           ; preds = %SW_C4
  %L71 = load i128, ptr %A70, align 4
  switch i128 %L71, label %SW_D72 [
    i128 10511555887588238159, label %SW_C73
    i128 3555958661618063078, label %SW_C74
    i128 15474458894586131209, label %SW_C75
  ]

BB69:                                             ; preds = %SW_C73, %SW_D72
  ret i32 %LGV1

T4:                                               ; preds = %SW_C16
  br label %BB3

F5:                                               ; preds = %F5, %SW_C16
  br i1 %C5, label %F5, label %BB3

SW_D13:                                           ; preds = %T7
  br label %BB12

SW_C43:                                           ; preds = %T7
  ret i32 %0

SW_C44:                                           ; preds = %SW_C44, %T7
  br i1 %LGV9, label %SW_C44, label %BB12

T5:                                               ; preds = %SW_C23
  br label %BB4

F6:                                               ; preds = %F6, %SW_C23
  %L14 = load i1, ptr %A12, align 1
  br i1 %L14, label %F6, label %BB4

SW_D24:                                           ; preds = %SW_C21
  br label %BB23

SW_C45:                                           ; preds = %SW_C21
  br label %BB23

SW_C46:                                           ; preds = %SW_C21
  ret i32 0

SW_C47:                                           ; preds = %SW_C21
  ret i32 %LGV1

SW_D18:                                           ; preds = %SW_C20
  br label %BB9

SW_C48:                                           ; preds = %SW_C48, %SW_C20
  %L51 = load i1, ptr %A50, align 1
  br i1 %L51, label %SW_C48, label %BB9

SW_D53:                                           ; preds = %SW_C33
  br label %BB52

SW_C54:                                           ; preds = %SW_C54, %SW_C33
  %B78 = add i1 %C13, true
  %L64 = load i1, ptr %A63, align 1
  store i1 %B78, ptr @G.27, align 1
  br i1 %L64, label %BB52, label %SW_C54

SW_C55:                                           ; preds = %SW_C33
  %LGV65 = load i32, ptr @G.31, align 4
  %G25 = getelementptr double, ptr %A3, i1 %LGV9
  store ptr %G25, ptr %A15, align 8
  ret i32 %LGV65

SW_C56:                                           ; preds = %SW_C33
  br label %BB52

SW_C57:                                           ; preds = %SW_C33
  %LGV66 = load i32, ptr @G.32, align 4
  %C18 = icmp sle <8 x i8> splat (i8 1), splat (i8 1)
  store <8 x i1> %C18, ptr %A76, align 1
  ret i32 %LGV66

SW_C58:                                           ; preds = %SW_C33
  ret i32 0

SW_C59:                                           ; preds = %SW_C33
  %C23 = fcmp ole double %a, %a
  store i1 %C23, ptr poison, align 1
  br label %BB52

SW_C60:                                           ; preds = %SW_C60, %SW_C33
  %L68 = load i1, ptr %A67, align 1
  br i1 %L68, label %BB52, label %SW_C60

SW_C61:                                           ; preds = %SW_C33
  ret i32 %B9

SW_D72:                                           ; preds = %SW_C42
  br label %BB69

SW_C73:                                           ; preds = %SW_C73, %SW_C42
  %L77 = load i1, ptr %A76, align 1
  br i1 %L77, label %SW_C73, label %BB69

SW_C74:                                           ; preds = %SW_C42
  ret i32 0

SW_C75:                                           ; preds = %SW_C42
  ret i32 %0

SW_D26:                                           ; preds = %SW_D26, %BB23
  %L69 = load i1, ptr %A68, align 1
  br i1 %L69, label %SW_D26, label %BB21

SW_C49:                                           ; preds = %BB23
  br label %BB21

SW_C50:                                           ; preds = %BB23
  ret i32 %0

SW_C51:                                           ; preds = %SW_C51, %BB23
  br i1 %C22, label %BB21, label %SW_C51

SW_C52:                                           ; preds = %BB23
  ret i32 %LGV11

SW_C53:                                           ; preds = %SW_C53, %BB23
  br i1 %C22, label %SW_C53, label %BB21

SW_C62:                                           ; preds = %SW_C62, %BB23
  %L73 = load i1, ptr %A72, align 1
  br i1 %L73, label %SW_C62, label %BB21

SW_C63:                                           ; preds = %SW_C63, %BB23
  %L75 = load i1, ptr %A74, align 1
  br i1 %L75, label %SW_C63, label %BB21

SW_C64:                                           ; preds = %SW_C64, %BB23
  %L78 = load i1, ptr %A77, align 1
  br i1 %L78, label %SW_C64, label %BB21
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
  %A32 = alloca i1, align 1
  store i1 false, ptr %A32, align 1
  %A21 = alloca i128, align 8
  store i128 0, ptr %A21, align 4
  %A15 = alloca i1, align 1
  store i1 poison, ptr %A15, align 1
  %A17 = alloca i1, align 1
  store i1 true, ptr %A17, align 1
  %A4 = alloca ptr, align 8
  store ptr poison, ptr %A4, align 8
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
  %C8 = fcmp uno double %a, %L7
  %L1 = load double, ptr %A3, align 8
  %C3 = fcmp ole double %a, %L1
  %G = getelementptr ptr, ptr %A5, i64 -1
  store i1 %C8, ptr %G, align 1
  store i1 %C3, ptr poison, align 1
  store ptr %G4, ptr %G, align 8
  br i1 %C, label %T, label %F

BB:                                               ; preds = %BB1, %T
  %B = fdiv double %a, %a
  %G5 = getelementptr double, ptr %G, i16 %L3
  %L2 = load i1, ptr %G5, align 1
  store i1 %C, ptr %G, align 1
  %B3 = frem double %B, %L1
  store double %B, ptr @G.8, align 8
  %B6 = fdiv double %a, +inf
  %C2 = fcmp oeq float f0x7F7FFFFF, 4.200000e+01
  %1 = fptoui double %B6 to i8
  %L8 = load i32, ptr %A6, align 4
  %C7 = icmp slt i1 %C, %L2
  store i1 %C7, ptr %A13, align 1
  store i1 %L2, ptr %A4, align 1
  switch i32 %L8, label %SW_D9 [
    i32 -14745244, label %SW_C10
    i32 -1072081534, label %SW_C11
    i32 64460970, label %SW_C12
    i32 -1256766069, label %SW_C13
    i32 -1506169593, label %SW_C14
  ]

BB2:                                              ; preds = %SW_C14, %SW_C13, %BB20, %SW_C10
  %C9 = fcmp ult double %a, %a
  store i1 %C2, ptr %A3, align 1
  store ptr %G5, ptr @G.22, align 8
  store double %B3, ptr %A, align 8
  store i1 %C9, ptr %G5, align 1
  ret i8 %1

T:                                                ; preds = %T, %0
  %2 = phi <8 x i8> [ zeroinitializer, %T ], [ zeroinitializer, %0 ]
  %L = load i1, ptr %A, align 1
  %B9 = lshr i32 -1, -2147483648
  %C4 = fcmp oge double %a, %a
  %G1 = getelementptr i16, ptr %A, i1 %C
  %L5 = load double, ptr %G1, align 8
  %B1 = or i1 %L, %C
  %C13 = fcmp ogt double %a, %L5
  store i1 %C5, ptr %A5, align 1
  store i1 %C4, ptr @G.5, align 1
  store ptr %G1, ptr poison, align 8
  store i32 %B9, ptr %G1, align 4
  store i1 %C13, ptr %A15, align 1
  store <8 x i8> %2, ptr %G1, align 8
  br i1 %B1, label %T, label %BB

F:                                                ; preds = %0
  %B2 = srem <4 x i32> zeroinitializer, splat (i32 42)
  %B5 = or i1 %C, %C3
  %B8 = udiv <4 x i32> %B2, %B2
  %C1 = fcmp olt double %a, 4.200000e+01
  %B18 = urem <4 x i32> %B2, splat (i32 65536)
  store <4 x i32> %B2, ptr poison, align 16
  %B10 = urem <4 x i32> %B8, splat (i32 -2147483648)
  store i1 %B5, ptr @G, align 1
  store i1 %C1, ptr @G.15, align 1
  %L4 = load i1, ptr %A2, align 1
  store <4 x i32> %B8, ptr @G.20, align 16
  store <4 x i32> %B10, ptr %A6, align 16
  store <4 x i32> %B2, ptr %A4, align 16
  store <4 x i32> %B18, ptr @G.17, align 16
  switch i1 %L4, label %SW_D [
    i1 false, label %SW_C
    i1 true, label %SW_C5
  ]

BB1:                                              ; preds = %SW_C5, %SW_C, %SW_D
  %C14 = icmp sge i64 0, 4294967296
  %B13 = lshr i1 %L4, %B5
  %G2 = getelementptr i16, ptr %A6, i64 9223372036854775807
  store ptr %G2, ptr %A4, align 8
  store i1 %B13, ptr %G2, align 1
  store i1 %C14, ptr @G.6, align 1
  br label %BB

SW_D:                                             ; preds = %F
  br label %BB1

SW_C:                                             ; preds = %F
  %B11 = and <8 x i8> zeroinitializer, zeroinitializer
  store <8 x i8> %B11, ptr %A13, align 8
  store <8 x i8> %B11, ptr %A4, align 8
  br label %BB1

SW_C5:                                            ; preds = %F
  %C6 = fcmp false double %a, +qnan
  %B4 = udiv i64 0, 42
  store i64 %B4, ptr %A2, align 4
  %C12 = fcmp ord double %a, %a
  %B15 = xor <4 x i32> %B2, splat (i32 -2147483648)
  store i1 %C6, ptr %A2, align 1
  store i1 %C12, ptr %A13, align 1
  store i1 %C6, ptr poison, align 1
  store <4 x i32> %B15, ptr %A15, align 16
  br label %BB1

SW_D9:                                            ; preds = %BB
  %B7 = sdiv exact i1 %C3, false
  store i1 %B7, ptr poison, align 1
  ret i8 0

SW_C10:                                           ; preds = %BB
  br label %BB2

SW_C11:                                           ; preds = %BB
  %C20 = fcmp une double %a, 1.000000e+00
  %L22 = load i128, ptr %A21, align 4
  switch i128 %L22, label %SW_D23 [
    i128 7583844828087338171, label %SW_C24
    i128 8136585632502516680, label %SW_C25
    i128 6984070271983338093, label %SW_C26
    i128 7315025416131175967, label %SW_C27
    i128 1124565735201345749, label %SW_C28
    i128 14820689149016926029, label %SW_C29
    i128 11658245170588617648, label %SW_C30
    i128 2801410495805536751, label %SW_C31
  ]

BB20:                                             ; preds = %SW_C31, %SW_C30, %SW_C28, %SW_C27, %SW_C26, %SW_C24, %SW_D23
  store i1 %C20, ptr %A17, align 1
  br label %BB2

SW_C12:                                           ; preds = %BB
  %LGV16 = load i1, ptr @G.27, align 1
  %L18 = load i1, ptr %A17, align 1
  br i1 %L18, label %T14, label %F15

BB13:                                             ; preds = %F15, %T14
  %3 = phi double [ %a, %F15 ], [ %LGV11, %T14 ]
  %LGV12 = load i1, ptr @G.30, align 1
  %B14 = and i1 %LGV12, true
  %C11 = fcmp ueq double %a, %B6
  store double %3, ptr @G.29, align 8
  store i1 %C11, ptr %G5, align 1
  store i1 %B14, ptr %A15, align 1
  ret i8 %1

SW_C13:                                           ; preds = %BB
  %B12 = ashr i64 1, -9223372036854775808
  store i64 %B12, ptr @G.10, align 4
  br label %BB2

SW_C14:                                           ; preds = %BB
  %B19 = fadd bfloat +inf, +qnan
  store bfloat %B19, ptr @G.33, align 2
  br label %BB2

T14:                                              ; preds = %T14, %SW_C12
  %LGV11 = load double, ptr @G.28, align 8
  %C10 = fcmp uno double %a, %a
  store i1 %C10, ptr %A17, align 1
  br i1 %LGV16, label %T14, label %BB13

F15:                                              ; preds = %SW_C12
  br label %BB13

SW_D23:                                           ; preds = %SW_C11
  br label %BB20

SW_C24:                                           ; preds = %SW_C11
  br label %BB20

SW_C25:                                           ; preds = %SW_C11
  ret i8 42

SW_C26:                                           ; preds = %SW_C11
  br label %BB20

SW_C27:                                           ; preds = %SW_C11
  br label %BB20

SW_C28:                                           ; preds = %SW_C11
  br label %BB20

SW_C29:                                           ; preds = %SW_C11
  ret i8 %LGV

SW_C30:                                           ; preds = %SW_C30, %SW_C11
  %L33 = load i1, ptr %A32, align 1
  %B34 = and i1 %C20, true
  store i1 %B34, ptr poison, align 1
  br i1 %L33, label %SW_C30, label %BB20

SW_C31:                                           ; preds = %SW_C11
  br label %BB20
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
