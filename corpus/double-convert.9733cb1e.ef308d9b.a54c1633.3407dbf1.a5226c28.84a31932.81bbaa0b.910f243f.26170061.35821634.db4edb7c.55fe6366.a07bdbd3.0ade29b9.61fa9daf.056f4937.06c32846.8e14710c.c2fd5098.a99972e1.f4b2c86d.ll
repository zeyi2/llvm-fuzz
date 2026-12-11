; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+f,+zicond,+zfh,+zbs,+xtheadba,+zve64d,+zve32x -O2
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
@G.28 = global i128 -170141183460469231731687303715884105728
@G.29 = global double 4.200000e+01
@G.30 = global i32 0
@G.31 = global i1 true
@G.32 = global <8 x i8> splat (i8 16)
@G.33 = global i16 -1
@G.34 = global <4 x float> zeroinitializer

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
  %A58 = alloca i1, align 1
  store i1 true, ptr %A58, align 1
  %A55 = alloca i1, align 1
  store i1 false, ptr %A55, align 1
  %A56 = alloca i1, align 1
  store i1 false, ptr %A56, align 1
  %A53 = alloca i1, align 1
  store i1 true, ptr %A53, align 1
  %A4 = alloca i32, align 4
  store i32 0, ptr %A4, align 4
  %A21 = alloca i128, align 8
  store i128 poison, ptr %A21, align 4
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

BB14:                                             ; preds = %BB3, %SW_C39, %SW_C38, %SW_C37
  %0 = phi <8 x i8> [ splat (i8 1), %BB3 ], [ %LGV59, %SW_C39 ], [ splat (i8 -1), %SW_C38 ], [ splat (i8 -1), %SW_C37 ]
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
  %1 = tail call i32 @llvm.fptoui.sat.i32.f64(double %a)
  %I = insertelement <4 x i32> %LGV, i32 %LGV1, i1 false
  store <4 x i32> %I, ptr %A, align 16
  store i1 %C, ptr @G.5, align 1
  store <8 x i8> %0, ptr %A6, align 8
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

BB:                                               ; preds = %BB4, %BB2, %BB16, %SW_C3, %BB5, %SW_D
  %2 = phi <4 x i32> [ zeroinitializer, %BB4 ], [ %LGV, %BB2 ], [ splat (i32 1), %BB16 ], [ splat (i32 42), %SW_C3 ], [ %LGV, %BB5 ], [ splat (i32 -1), %SW_D ]
  store <4 x i32> %2, ptr @G.17, align 16
  %C7 = fcmp ugt double %a, %LGV2
  store i1 %C7, ptr %A7, align 1
  ret i32 %1

SW_D:                                             ; preds = %BB14
  %C3 = fcmp false double %a, %LGV2
  store i1 %C3, ptr @G.6, align 1
  store i1 %C3, ptr @G.15, align 1
  br label %BB

SW_C:                                             ; preds = %BB14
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
  %3 = phi i8 [ -128, %SW_C22 ], [ -1, %SW_C19 ], [ 42, %SW_C18 ], [ %L, %SW_D12 ]
  %LGV15 = load i32, ptr @G.26, align 4
  %L4 = load i1, ptr %A3, align 1
  %B16 = sub i32 %1, %LGV15
  store i32 %B16, ptr poison, align 4
  store i8 %3, ptr %A15, align 1
  switch i1 %L4, label %SW_D5 [
    i1 true, label %SW_C31
    i1 false, label %SW_C32
  ]

BB2:                                              ; preds = %SW_C32, %SW_C31, %SW_D5
  br label %BB

SW_C6:                                            ; preds = %BB4, %BB14
  %LGV8 = load i16, ptr @G.33, align 2
  %LGV7 = load i1, ptr @G.27, align 1
  switch i16 %LGV8, label %SW_D9 [
    i16 -14299, label %SW_C51
    i16 31953, label %SW_C52
    i16 25321, label %SW_C53
    i16 -10889, label %SW_C54
  ]

BB4:                                              ; preds = %SW_C54, %SW_C53, %SW_C52, %SW_D9
  %G = getelementptr ptr, ptr %A6, i8 42
  %L1 = load i1, ptr %G, align 1
  %C15 = icmp ult i1 %L1, %LGV7
  %C9 = fcmp one double %a, f0x7FEFFFFFFFFFFFFF
  store ptr %G, ptr %A40, align 8
  store i1 %C15, ptr @G.12, align 1
  br i1 %C9, label %BB, label %SW_C6

SW_C7:                                            ; preds = %BB14
  %LGV3 = load i16, ptr @G.11, align 2
  %C4 = icmp slt i16 1, %LGV3
  store i1 %C4, ptr %A1, align 1
  ret i32 %1

SW_C8:                                            ; preds = %BB14
  %LGV12 = load i32, ptr @G.7, align 4
  %C11 = icmp ult i32 %LGV12, %1
  store i1 %C11, ptr %A6, align 1
  ret i32 %LGV12

SW_C9:                                            ; preds = %BB14
  %4 = phi i64 [ 4294967296, %BB14 ]
  store i64 %4, ptr poison, align 4
  ret i32 %1

SW_D8:                                            ; preds = %SW_C
  %LGV4 = load <4 x i32>, ptr @G.20, align 16
  %LGV9 = load i1, ptr @G.6, align 1
  %C2 = icmp uge i1 %LGV9, true
  %L11 = load i1, ptr %A10, align 1
  store i1 %C2, ptr poison, align 1
  %B5 = mul <4 x i32> %LGV4, splat (i32 42)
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

BB1:                                              ; preds = %SW_C17, %SW_C16, %SW_C14, %SW_C13, %SW_C12, %BB18
  %B4 = shl i1 %L11, %C5
  store i1 %B4, ptr @G, align 1
  %L19 = load i64, ptr %A18, align 4
  %C13 = icmp ugt i64 %L19, -9223372036854775808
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
  store <4 x i1> %C1, ptr %A2, align 1
  store <4 x i1> %C1, ptr poison, align 1
  br label %BB1

SW_C15:                                           ; preds = %BB6
  %LGV6 = load i128, ptr @G.25, align 4
  %C12 = icmp sle i128 42, %LGV6
  %L37 = load i1, ptr %A36, align 1
  store i1 %C12, ptr @G.5, align 1
  br i1 %L37, label %T34, label %F35

BB33:                                             ; preds = %F35, %T34
  ret i32 42

SW_C16:                                           ; preds = %BB6
  br label %BB1

SW_C17:                                           ; preds = %BB6
  br label %BB1

T:                                                ; preds = %SW_D2
  %C10 = icmp sgt i32 1, %1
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
  ret i32 %1

SW_C21:                                           ; preds = %SW_C5
  %LGV14 = load float, ptr @G.24, align 4
  %L10 = load i16, ptr %A9, align 2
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
  ret i32 %1

SW_C22:                                           ; preds = %SW_C5
  br label %BB8

SW_D11:                                           ; preds = %SW_C21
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
  %C22 = icmp uge i128 -1, 170141183460469231731687303715884105727
  store i1 %C22, ptr poison, align 1
  br label %BB2

SW_C31:                                           ; preds = %BB8
  br label %BB2

SW_C32:                                           ; preds = %SW_C32, %BB8
  %B18 = fmul bfloat +qnan, 9.183550e-41
  store bfloat %B18, ptr poison, align 2
  br i1 %C, label %SW_C32, label %BB2

T34:                                              ; preds = %SW_C15
  %LGV17 = load i128, ptr @G.28, align 4
  %B20 = udiv i128 %LGV6, %LGV17
  store i128 %B20, ptr %A21, align 4
  br label %BB33

F35:                                              ; preds = %SW_C15
  br label %BB33

SW_D20:                                           ; preds = %SW_D20, %BB1
  br i1 %C13, label %SW_D20, label %BB17

SW_C33:                                           ; preds = %BB1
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
  br label %BB14

SW_C39:                                           ; preds = %start
  %LGV59 = load <8 x i8>, ptr @G.32, align 8
  br label %BB14

SW_C40:                                           ; preds = %start
  %L5 = load i32, ptr %A4, align 4
  switch i32 %L5, label %SW_D6 [
    i32 50784479, label %SW_C43
    i32 -1047581448, label %SW_C44
    i32 -1618409811, label %SW_C45
    i32 -523002477, label %SW_C46
    i32 -1127065056, label %SW_C47
    i32 -2062243091, label %SW_C48
    i32 -1127349498, label %SW_C49
    i32 -2069369872, label %SW_C50
  ]

BB3:                                              ; preds = %SW_C50, %SW_C49, %SW_C48, %SW_C46, %SW_C45, %SW_C44, %SW_C43
  %LGV58 = load <8 x i8>, ptr @G.9, align 8
  br label %BB14

SW_D17:                                           ; preds = %SW_C4
  %LGV23 = load i32, ptr @G.30, align 4
  %B24 = or i32 %LGV1, %LGV23
  store i32 %B24, ptr @G.7, align 4
  br label %BB16

SW_C41:                                           ; preds = %SW_C4
  br label %BB16

SW_C42:                                           ; preds = %SW_C4
  %C16 = icmp sle i128 0, 42
  store i1 %C16, ptr @G, align 1
  ret i32 %LGV1

SW_D6:                                            ; preds = %SW_C40
  %LGV51 = load i32, ptr @G.26, align 4
  ret i32 -1

SW_C43:                                           ; preds = %SW_C40
  br label %BB3

SW_C44:                                           ; preds = %SW_C44, %SW_C40
  %LGV52 = load i1, ptr @G.5, align 1
  %L54 = load i1, ptr %A53, align 1
  br i1 %L54, label %BB3, label %SW_C44

SW_C45:                                           ; preds = %SW_C40
  br label %BB3

SW_C46:                                           ; preds = %SW_C46, %SW_C40
  %LGV55 = load i1, ptr @G.31, align 1
  br i1 %LGV55, label %SW_C46, label %BB3

SW_C47:                                           ; preds = %SW_C40
  ret i32 0

SW_C48:                                           ; preds = %SW_C48, %SW_C40
  %L57 = load i1, ptr %A56, align 1
  br i1 %L57, label %SW_C48, label %BB3

SW_C49:                                           ; preds = %SW_C40
  br label %BB3

SW_C50:                                           ; preds = %SW_C40
  br label %BB3

SW_D9:                                            ; preds = %SW_C6
  br label %BB4

SW_C51:                                           ; preds = %SW_C6
  ret i32 -1

SW_C52:                                           ; preds = %SW_C52, %SW_C6
  %L56 = load i1, ptr %A55, align 1
  br i1 %L56, label %BB4, label %SW_C52

SW_C53:                                           ; preds = %SW_C6
  br label %BB4

SW_C54:                                           ; preds = %SW_C54, %SW_C6
  %LGV57 = load i1, ptr @G.27, align 1
  %L59 = load i1, ptr %A58, align 1
  br i1 %L59, label %SW_C54, label %BB4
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
  %A9 = alloca i128, align 8
  store i128 42, ptr %A9, align 4
  %A8 = alloca i1, align 1
  store i1 false, ptr %A8, align 1
  %A7 = alloca i32, align 4
  store i32 -1, ptr %A7, align 4
  %A13 = alloca i1, align 1
  store i1 poison, ptr %A13, align 1
  %A6 = alloca i32, align 4
  store i32 1, ptr %A6, align 4
  %A2 = alloca i1, align 1
  store i1 true, ptr %A2, align 1
  %LGV = load i8, ptr @G.23, align 1
  %C5 = icmp ugt i8 %LGV, %LGV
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

BB:                                               ; preds = %BB7, %T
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
  store double %B3, ptr %A, align 8
  ret i8 %1

T:                                                ; preds = %T, %0
  %L = load i1, ptr %A, align 1
  %B9 = lshr i32 -1, -2147483648
  %C4 = fcmp oge double %a, %a
  %G1 = getelementptr i16, ptr %A, i1 %C
  %B1 = or i1 %L, %C
  store i1 %C5, ptr %A5, align 1
  store i1 %C4, ptr @G.5, align 1
  store ptr %G1, ptr poison, align 8
  store i32 %B9, ptr %G1, align 4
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
  switch i1 %L4, label %SW_D [
    i1 false, label %SW_C
    i1 true, label %SW_C5
  ]

BB1:                                              ; preds = %SW_C5, %SW_C, %BB3
  %L11 = load i128, ptr %A9, align 4
  switch i128 %L11, label %SW_D12 [
    i128 7970404459948995700, label %SW_C20
    i128 15224998735679775993, label %SW_C21
    i128 12090119714893107550, label %SW_C22
    i128 10723370006626117639, label %SW_C23
    i128 10732953512622927757, label %SW_C24
  ]

BB7:                                              ; preds = %SW_C24, %SW_C22, %SW_C21, %SW_D12
  br label %BB

SW_D:                                             ; preds = %F
  %L9 = load i32, ptr %A7, align 4
  store i32 %L9, ptr poison, align 4
  switch i32 %L9, label %SW_D10 [
    i32 -1835988367, label %SW_C15
    i32 18956364, label %SW_C16
    i32 -1201568606, label %SW_C17
    i32 -702282921, label %SW_C18
    i32 2006331151, label %SW_C19
  ]

BB3:                                              ; preds = %SW_C19, %BB4, %SW_C16, %SW_C15
  br label %BB1

SW_C:                                             ; preds = %F
  %B11 = and <8 x i8> zeroinitializer, zeroinitializer
  store <8 x i8> %B11, ptr %A13, align 8
  br label %BB1

SW_C5:                                            ; preds = %F
  %C22 = icmp sgt i1 %C1, false
  %B4 = udiv i64 0, 42
  store i64 %B4, ptr %A2, align 4
  %C12 = fcmp ord double %a, %a
  store i1 %C22, ptr %A2, align 1
  store i1 %C12, ptr %A13, align 1
  store i1 %C12, ptr %A8, align 1
  br label %BB1

SW_D9:                                            ; preds = %BB
  %B7 = sdiv exact i1 %C3, false
  store i1 %B7, ptr poison, align 1
  ret i8 0

SW_C10:                                           ; preds = %BB
  br label %BB2

SW_C11:                                           ; preds = %BB
  br label %BB2

SW_C12:                                           ; preds = %BB
  ret i8 %1

SW_C13:                                           ; preds = %BB
  %C11 = fcmp ueq double %a, %L1
  store i1 %C11, ptr @G.6, align 1
  store i1 %C11, ptr %A8, align 1
  br label %BB2

SW_C14:                                           ; preds = %BB
  br label %BB2

SW_D10:                                           ; preds = %SW_D
  ret i8 %LGV

SW_C15:                                           ; preds = %SW_D
  br label %BB3

SW_C16:                                           ; preds = %SW_D
  %C6 = fcmp ult double %a, %L7
  store i1 %C6, ptr %A8, align 1
  br label %BB3

SW_C17:                                           ; preds = %SW_D
  %B27 = ashr i1 true, false
  br i1 %B27, label %T5, label %F6

BB4:                                              ; preds = %F6, %T5
  br label %BB3

SW_C18:                                           ; preds = %SW_D
  %B20 = fsub double %a, 4.200000e+01
  store double %B20, ptr @G.29, align 8
  ret i8 %LGV

SW_C19:                                           ; preds = %SW_D
  br label %BB3

T5:                                               ; preds = %SW_C17
  br label %BB4

F6:                                               ; preds = %F6, %SW_C17
  %B29 = fdiv <4 x float> splat (float +inf), splat (float +qnan)
  %L10 = load i1, ptr %A8, align 1
  store <4 x float> %B29, ptr @G.34, align 16
  br i1 %L10, label %BB4, label %F6

SW_D12:                                           ; preds = %BB1
  br label %BB7

SW_C20:                                           ; preds = %BB1
  %B28 = ashr i128 %L11, 170141183460469231731687303715884105727
  store i128 %B28, ptr poison, align 4
  ret i8 %LGV

SW_C21:                                           ; preds = %SW_C21, %BB1
  br i1 %C5, label %SW_C21, label %BB7

SW_C22:                                           ; preds = %BB1
  br label %BB7

SW_C23:                                           ; preds = %BB1
  ret i8 0

SW_C24:                                           ; preds = %SW_C24, %BB1
  br i1 %C1, label %SW_C24, label %BB7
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
