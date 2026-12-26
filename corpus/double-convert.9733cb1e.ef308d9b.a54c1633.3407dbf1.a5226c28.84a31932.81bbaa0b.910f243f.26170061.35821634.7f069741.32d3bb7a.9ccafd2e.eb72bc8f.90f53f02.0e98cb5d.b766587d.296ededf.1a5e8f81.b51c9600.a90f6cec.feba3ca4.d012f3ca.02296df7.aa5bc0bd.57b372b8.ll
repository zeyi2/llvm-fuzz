; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+f,+zbkb,+zihintpause,+zbb,+zvkb,+m,+zbs,+zicond,+c -O1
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
@G.21 = global float 1.401300e-45
@G.22 = global double 1.000000e+00
@G.23 = global i1 false
@G.24 = global i32 1
@G.25 = global i1 false
@G.26 = global float 0.000000e+00
@G.27 = global double 1.000000e+00
@G.28 = global ptr poison
@G.29 = global i64 1
@G.30 = global half 5.960460e-08
@G.31 = global ptr poison
@G.32 = global ptr poison
@G.33 = global i8 16
@G.34 = global i16 42
@G.35 = global <8 x i1> splat (i1 true)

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
  %A66 = alloca i1, align 1
  store i1 true, ptr %A66, align 1
  %A54 = alloca i32, align 4
  store i32 65536, ptr %A54, align 4
  %A51 = alloca i1, align 1
  store i1 true, ptr %A51, align 1
  %A48 = alloca i1, align 1
  store i1 false, ptr %A48, align 1
  %A12 = alloca i32, align 4
  store i32 65536, ptr %A12, align 4
  %A17 = alloca ptr, align 8
  store ptr poison, ptr %A17, align 8
  %A14 = alloca i1, align 1
  store i1 poison, ptr %A14, align 1
  %A13 = alloca i1, align 1
  store i1 poison, ptr %A13, align 1
  %A16 = alloca i1, align 1
  store i1 poison, ptr %A16, align 1
  %A57 = alloca i1, align 1
  store i1 false, ptr %A57, align 1
  %A47 = alloca i128, align 8
  store i128 0, ptr %A47, align 4
  %A39 = alloca i1, align 1
  store i1 true, ptr %A39, align 1
  %A37 = alloca i1, align 1
  store i1 false, ptr %A37, align 1
  %A34 = alloca i1, align 1
  store i1 false, ptr %A34, align 1
  %A4 = alloca i128, align 8
  store i128 0, ptr %A4, align 4
  %A27 = alloca ptr, align 8
  store ptr poison, ptr %A27, align 8
  %A11 = alloca i64, align 8
  store i64 1, ptr %A11, align 4
  %A3 = alloca <2 x i64>, align 16
  store <2 x i64> poison, ptr %A3, align 16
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

BB:                                               ; preds = %SW_C6, %BB8, %BB9, %SW_C3, %BB5, %SW_D
  %1 = phi <4 x i32> [ zeroinitializer, %SW_C6 ], [ %LGV, %BB8 ], [ splat (i32 1), %BB9 ], [ splat (i32 42), %SW_C3 ], [ %LGV, %BB5 ], [ splat (i32 -1), %SW_D ]
  %C10 = icmp ult i32 0, %0
  store <4 x i32> %1, ptr @G.17, align 16
  %C7 = fcmp ugt double %a, %LGV2
  %L48 = load i128, ptr %A47, align 4
  switch i128 %L48, label %SW_D49 [
    i128 13738336407787890094, label %SW_C50
    i128 3747762406602758225, label %SW_C51
    i128 10812319435824932309, label %SW_C52
    i128 13277541776109620362, label %SW_C53
    i128 4589815805134810554, label %SW_C54
    i128 10466315872248952852, label %SW_C55
  ]

BB45:                                             ; preds = %SW_C55, %SW_C54, %BB11, %SW_C50, %SW_D49
  store i1 %C7, ptr %A7, align 1
  ret i32 %0

SW_D:                                             ; preds = %start
  %C3 = fcmp false double %a, %LGV2
  store i1 %C3, ptr @G.6, align 1
  store i1 %C3, ptr @G.15, align 1
  br label %BB

SW_C:                                             ; preds = %start
  %L7 = load i16, ptr %A6, align 2
  %G = getelementptr i16, ptr %A1, i1 true
  store i16 %L7, ptr @G.19, align 2
  store ptr %G, ptr %A11, align 8
  %C23 = icmp sle <4 x i32> splat (i32 65536), zeroinitializer
  store <4 x i1> %C23, ptr %A11, align 1
  switch i16 %L7, label %SW_D8 [
    i16 10452, label %SW_C10
  ]

BB5:                                              ; preds = %BB1
  %C13 = fcmp ule double %a, %a
  store i1 %C13, ptr %A14, align 1
  br label %BB

SW_C3:                                            ; preds = %SW_C3, %start
  %LGV10 = load i1, ptr @G.6, align 1
  %B = shl i32 %LGV1, 42
  store i32 %B, ptr %A1, align 4
  store i1 %LGV10, ptr %A5, align 1
  br i1 %LGV10, label %SW_C3, label %BB

SW_C4:                                            ; preds = %start
  %L12 = load i64, ptr %A11, align 4
  %G22 = getelementptr ptr, ptr %A1, i64 %L12
  store ptr %G22, ptr @G.32, align 8
  switch i64 %L12, label %SW_D13 [
    i64 3261910579327728080, label %SW_C23
    i64 1192388343366084496, label %SW_C24
    i64 8251095907565395487, label %SW_C25
    i64 2428393398204751156, label %SW_C26
    i64 -2164958913345992321, label %SW_C27
  ]

BB9:                                              ; preds = %SW_C26, %SW_C25, %SW_C24, %SW_D13
  br label %BB

SW_C5:                                            ; preds = %start
  %G7 = getelementptr double, ptr %A34, i8 -128
  %LGV11 = load i32, ptr @G.18, align 4
  store i32 %LGV11, ptr %A5, align 4
  %B44 = shl i32 %LGV11, 0
  store ptr %G7, ptr %A48, align 8
  switch i32 %B44, label %SW_D9 [
    i32 -22148958, label %SW_C41
  ]

BB7:                                              ; preds = %SW_C41, %BB12
  switch i32 %B44, label %SW_D12 [
    i32 -637726224, label %SW_C18
    i32 -608985386, label %SW_C19
    i32 1750926745, label %SW_C20
    i32 1952821646, label %SW_C21
    i32 1180934287, label %SW_C22
  ]

BB8:                                              ; preds = %SW_C22, %BB3, %SW_C18, %SW_D12
  br label %BB

SW_C6:                                            ; preds = %SW_C6, %start
  %C9 = fcmp one double %a, f0x7FEFFFFFFFFFFFFF
  br i1 %C9, label %BB, label %SW_C6

SW_C7:                                            ; preds = %start
  %LGV3 = load i16, ptr @G.11, align 2
  %C4 = icmp slt i16 1, %LGV3
  store i1 %C4, ptr %A1, align 1
  %G8 = getelementptr double, ptr %A47, i128 1
  store i1 %C4, ptr @G.5, align 1
  store ptr %G8, ptr @G.31, align 8
  ret i32 %0

SW_C8:                                            ; preds = %start
  %LGV12 = load i32, ptr @G.7, align 4
  %C11 = icmp ult i32 %LGV12, %0
  store i1 %C11, ptr %A6, align 1
  ret i32 %LGV12

SW_C9:                                            ; preds = %start
  %G15 = getelementptr double, ptr %A5, i128 -1
  store ptr %G15, ptr %A17, align 8
  ret i32 %0

SW_D8:                                            ; preds = %SW_C
  %B29 = ashr <4 x i32> splat (i32 -1), splat (i32 1)
  %B9 = srem <4 x i32> %B29, %I
  %LGV4 = load <4 x i32>, ptr @G.20, align 16
  %LGV9 = load i1, ptr @G.6, align 1
  %C2 = icmp uge i1 %LGV9, true
  %L11 = load i1, ptr %A10, align 1
  store i1 %C2, ptr poison, align 1
  %B5 = mul <4 x i32> %LGV4, splat (i32 42)
  store <4 x i32> %B29, ptr %A11, align 16
  store <4 x i32> %B9, ptr @G.2, align 16
  br i1 %L11, label %T7, label %F8

BB6:                                              ; preds = %BB53, %T7
  %C5 = icmp ugt i16 %L7, -1
  %LGV22 = load <4 x i32>, ptr @G.14, align 16
  %B23 = mul <4 x i32> %LGV22, %LGV
  store <4 x i32> %B23, ptr @G.14, align 16
  store i1 %C5, ptr %A2, align 1
  %B2 = fmul double %a, 0.000000e+00
  store <4 x i32> %B5, ptr %A5, align 16
  store double %B2, ptr poison, align 8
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
  %C14 = icmp ugt i128 0, 42
  store i1 %C14, ptr %A16, align 1
  br label %BB5

SW_C10:                                           ; preds = %SW_C
  %C19 = fcmp olt double %a, %a
  store i1 %C19, ptr @G.12, align 1
  store i1 %C19, ptr @G, align 1
  ret i32 %LGV1

SW_D2:                                            ; preds = %BB10, %BB6
  %LGV6 = load float, ptr @G.21, align 4
  %C8 = fcmp false float 0.000000e+00, %LGV6
  %B14 = udiv i1 %C5, %LGV9
  %G6 = getelementptr i1, ptr %A15, i1 %B14
  store i1 %C8, ptr %G6, align 1
  br i1 %L11, label %T, label %F

BB18:                                             ; preds = %T
  %LGV13 = load <2 x i64>, ptr @G.16, align 16
  %LGV20 = load i128, ptr @G.13, align 4
  br i1 %C5, label %T11, label %F12

BB10:                                             ; preds = %BB2, %T11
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
  %C20 = fcmp ugt double %a, +inf
  store i1 %C20, ptr %G, align 1
  ret i32 42

SW_C16:                                           ; preds = %BB6
  %C49 = fcmp false double %a, %a
  %C15 = icmp sgt <4 x i32> zeroinitializer, %LGV4
  store <4 x i1> %C15, ptr %G, align 1
  store i1 %C49, ptr @G.25, align 1
  %B24 = shl i1 %C49, %C49
  store i1 %B24, ptr %G, align 1
  br label %BB1

SW_C17:                                           ; preds = %BB6
  %C12 = fcmp true double %a, f0x7FEFFFFFFFFFFFFF
  store i1 %C12, ptr %A13, align 1
  br label %BB1

T:                                                ; preds = %SW_D2
  %B7 = fsub double %a, 0.000000e+00
  %C6 = fcmp oeq double %a, %LGV2
  store i1 %B14, ptr %A7, align 1
  store i1 %C6, ptr %A5, align 1
  store double %B7, ptr %A3, align 8
  br label %BB18

F:                                                ; preds = %SW_D2
  ret i32 42

T7:                                               ; preds = %SW_D8
  %C30 = icmp ne i32 0, %0
  store i1 %C30, ptr @G.23, align 1
  br label %BB6

F8:                                               ; preds = %SW_D8
  %L55 = load i32, ptr %A54, align 4
  switch i32 %L55, label %SW_D56 [
    i32 -419114170, label %SW_C57
    i32 -1053847933, label %SW_C58
    i32 1819173252, label %SW_C59
    i32 -1235866461, label %SW_C60
    i32 -1556808152, label %SW_C61
    i32 324703932, label %SW_C62
    i32 -999654839, label %SW_C63
    i32 619048466, label %SW_C64
  ]

BB53:                                             ; preds = %SW_C62, %SW_C59, %SW_C57, %SW_D56
  %B8 = lshr i16 %L7, %L7
  store i16 %B8, ptr %A7, align 2
  br label %BB6

SW_D12:                                           ; preds = %BB7
  br label %BB8

SW_C18:                                           ; preds = %BB7
  br label %BB8

SW_C19:                                           ; preds = %BB3, %BB7
  %L5 = load i128, ptr %A4, align 4
  switch i128 %L5, label %SW_D6 [
    i128 11411315323616463934, label %SW_C28
    i128 4568465753219068700, label %SW_C29
    i128 14363270760181765987, label %SW_C30
    i128 3523680982533379271, label %SW_C31
    i128 17584965147165235233, label %SW_C32
    i128 8865056068065448588, label %SW_C33
  ]

BB3:                                              ; preds = %SW_C32, %SW_C31, %SW_C30, %SW_C29, %SW_C28, %SW_D6
  %L24 = load i1, ptr %A23, align 1
  store i1 %L24, ptr @G.5, align 1
  br i1 %L24, label %SW_C19, label %BB8

SW_C20:                                           ; preds = %BB7
  %C17 = icmp slt i32 %LGV11, -1
  store i1 %C17, ptr @G.5, align 1
  ret i32 %0

SW_C21:                                           ; preds = %BB7
  ret i32 %0

SW_C22:                                           ; preds = %BB7
  %B19 = ashr <4 x i32> splat (i32 42), %LGV
  %B11 = shl <2 x i64> splat (i64 -9223372036854775808), splat (i64 1)
  store <2 x i64> %B11, ptr poison, align 16
  store <4 x i32> %B19, ptr @G.2, align 16
  br label %BB8

SW_D13:                                           ; preds = %SW_C4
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
  br label %BB9

SW_C27:                                           ; preds = %SW_C4
  %B30 = udiv i64 %L12, 42
  %C51 = icmp uge <8 x i8> splat (i8 127), splat (i8 16)
  store i64 %B30, ptr %A11, align 4
  store <8 x i1> %C51, ptr @G.35, align 1
  ret i32 %LGV1

T11:                                              ; preds = %BB18
  br label %BB10

F12:                                              ; preds = %BB18
  %G26 = getelementptr i128, ptr %A6, i16 -1
  %C47 = fcmp oge float +qnan, +inf
  br i1 %C47, label %T3, label %F4

BB2:                                              ; preds = %BB4
  store ptr %G26, ptr %A27, align 8
  br label %BB10

T3:                                               ; preds = %F12
  %LGV15 = load float, ptr @G.26, align 4
  %C18 = fcmp oge float %LGV6, %LGV15
  store i1 %C18, ptr @G.6, align 1
  ret i32 %LGV1

F4:                                               ; preds = %F12
  switch i8 %L, label %SW_D5 [
    i8 -62, label %SW_C34
    i8 16, label %SW_C35
    i8 71, label %SW_C36
    i8 103, label %SW_C37
    i8 -120, label %SW_C38
    i8 -49, label %SW_C39
    i8 -30, label %SW_C40
  ]

BB4:                                              ; preds = %SW_C40, %SW_C36, %SW_C34, %SW_D5
  %C61 = fcmp one double %a, %a
  store i1 %C61, ptr %A57, align 1
  br label %BB2

SW_D6:                                            ; preds = %SW_D6, %SW_C19
  %L35 = load i1, ptr %A34, align 1
  br i1 %L35, label %SW_D6, label %BB3

SW_C28:                                           ; preds = %SW_C28, %SW_C19
  %L38 = load i1, ptr %A37, align 1
  br i1 %L38, label %SW_C28, label %BB3

SW_C29:                                           ; preds = %SW_C29, %SW_C19
  %L40 = load i1, ptr %A39, align 1
  br i1 %L40, label %BB3, label %SW_C29

SW_C30:                                           ; preds = %SW_C19
  %B1 = sub i128 %L5, %L5
  store i128 %B1, ptr %A39, align 4
  br label %BB3

SW_C31:                                           ; preds = %SW_C31, %SW_C19
  br i1 %C, label %BB3, label %SW_C31

SW_C32:                                           ; preds = %SW_C19
  %C22 = fcmp false double %a, %a
  store i1 %C22, ptr poison, align 1
  br label %BB3

SW_C33:                                           ; preds = %SW_C19
  %LGV42 = load i32, ptr @G.24, align 4
  ret i32 %LGV42

SW_D5:                                            ; preds = %F4
  br label %BB4

SW_C34:                                           ; preds = %F4
  %B13 = sub <8 x i8> zeroinitializer, splat (i8 127)
  store <8 x i8> %B13, ptr poison, align 8
  br label %BB4

SW_C35:                                           ; preds = %F4
  %B12 = and <4 x i1> %C23, %C23
  store <4 x i1> %B12, ptr %A57, align 1
  ret i32 2147483647

SW_C36:                                           ; preds = %F4
  br label %BB4

SW_C37:                                           ; preds = %F4
  ret i32 42

SW_C38:                                           ; preds = %F4
  ret i32 0

SW_C39:                                           ; preds = %F4
  ret i32 %0

SW_C40:                                           ; preds = %F4
  br label %BB4

SW_D49:                                           ; preds = %BB
  br label %BB45

SW_C50:                                           ; preds = %BB
  br label %BB45

SW_C51:                                           ; preds = %BB
  %C53 = fcmp ugt double %a, %a
  store i1 %C53, ptr @G, align 1
  ret i32 2147483647

SW_C52:                                           ; preds = %BB11, %BB
  %B55 = add <8 x i8> splat (i8 127), zeroinitializer
  %L13 = load i32, ptr %A12, align 4
  store <8 x i8> %B55, ptr @G.9, align 8
  switch i32 %L13, label %SW_D14 [
    i32 -1554800834, label %SW_C42
    i32 -729914931, label %SW_C43
    i32 1322075867, label %SW_C44
    i32 686503887, label %SW_C45
    i32 -2021076517, label %SW_C46
  ]

BB11:                                             ; preds = %SW_C45, %SW_C44
  %L58 = load i1, ptr %A57, align 1
  br i1 %L58, label %BB45, label %SW_C52

SW_C53:                                           ; preds = %BB
  ret i32 %0

SW_C54:                                           ; preds = %BB
  %G27 = getelementptr double, ptr %A17, i64 9223372036854775807
  store ptr %G27, ptr poison, align 8
  br label %BB45

SW_C55:                                           ; preds = %SW_C55, %BB
  br i1 %C10, label %SW_C55, label %BB45

SW_D9:                                            ; preds = %SW_C5
  switch i8 %L, label %SW_D15 [
    i8 -47, label %SW_C47
    i8 -83, label %SW_C48
    i8 -93, label %SW_C49
  ]

BB12:                                             ; preds = %SW_C49, %SW_C48, %SW_D15
  br label %BB7

SW_C41:                                           ; preds = %SW_C41, %SW_C5
  br i1 %C, label %BB7, label %SW_C41

SW_D14:                                           ; preds = %SW_C52
  ret i32 %LGV1

SW_C42:                                           ; preds = %SW_C52
  ret i32 0

SW_C43:                                           ; preds = %SW_C52
  ret i32 %0

SW_C44:                                           ; preds = %SW_C44, %SW_C52
  %L49 = load i1, ptr %A48, align 1
  br i1 %L49, label %BB11, label %SW_C44

SW_C45:                                           ; preds = %SW_C52
  br label %BB11

SW_C46:                                           ; preds = %SW_C52
  ret i32 %L13

SW_D15:                                           ; preds = %SW_D9
  br label %BB12

SW_C47:                                           ; preds = %SW_D9
  ret i32 0

SW_C48:                                           ; preds = %SW_D9
  br label %BB12

SW_C49:                                           ; preds = %SW_C49, %SW_D9
  %LGV50 = load i1, ptr @G.5, align 1
  %L52 = load i1, ptr %A51, align 1
  br i1 %L52, label %SW_C49, label %BB12

SW_D56:                                           ; preds = %SW_D56, %F8
  %LGV65 = load i1, ptr @G.6, align 1
  %L67 = load i1, ptr %A66, align 1
  br i1 %L67, label %SW_D56, label %BB53

SW_C57:                                           ; preds = %F8
  br label %BB53

SW_C58:                                           ; preds = %F8
  ret i32 42

SW_C59:                                           ; preds = %F8
  br label %BB53

SW_C60:                                           ; preds = %F8
  ret i32 %0

SW_C61:                                           ; preds = %F8
  %LGV68 = load i32, ptr @G.18, align 4
  ret i32 -1

SW_C62:                                           ; preds = %F8
  br label %BB53

SW_C63:                                           ; preds = %F8
  ret i32 0

SW_C64:                                           ; preds = %F8
  ret i32 %L55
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
  %A22 = alloca i1, align 1
  store i1 poison, ptr %A22, align 1
  %LGV7 = load i64, ptr @G.29, align 4
  %A8 = alloca ptr, align 8
  %G20 = getelementptr ptr, ptr %A8, i16 -1
  %G12 = getelementptr float, ptr %A8, i1 true
  store ptr poison, ptr %A8, align 8
  %C = fcmp true double %a, 4.940660e-324
  %A = alloca i1, align 1
  %L3 = load i16, ptr %A, align 2
  store i1 false, ptr %A, align 1
  %G19 = getelementptr float, ptr %G20, i16 %L3
  %A3 = alloca i1, align 1
  %L2 = load i16, ptr %A3, align 2
  %A5 = alloca i1, align 1
  %B10 = add i16 %L2, -1
  %L7 = load double, ptr %A5, align 8
  %G4 = getelementptr i16, ptr %A5, i16 %L3
  store i1 poison, ptr %A3, align 1
  store i1 poison, ptr %G20, align 1
  %C8 = fcmp uno double %a, %L7
  %L1 = load double, ptr %A3, align 8
  %C3 = fcmp ole double %a, %L1
  %G = getelementptr ptr, ptr %A5, i64 -1
  %L15 = load i128, ptr %G, align 4
  store i1 %C8, ptr %G, align 1
  store i1 %C3, ptr poison, align 1
  store ptr %G4, ptr %G, align 8
  store i16 %B10, ptr %G, align 2
  store ptr %G19, ptr @G.31, align 8
  switch i64 %LGV7, label %SW_D [
    i64 3651459315386502385, label %SW_C
  ]

BB6:                                              ; preds = %SW_C, %SW_D
  br i1 %C3, label %T12, label %F13

BB11:                                             ; preds = %T12
  %LGV16 = load half, ptr @G.30, align 2
  %C17 = fcmp oeq half 4.200000e+01, %LGV16
  %B17 = lshr i128 %L15, 170141183460469231731687303715884105727
  store ptr %A8, ptr @G.28, align 8
  br i1 %C, label %T, label %F

BB:                                               ; preds = %F, %T
  %B7 = ashr i16 %L3, -32768
  %B = fdiv double %a, %a
  %B20 = mul i64 %LGV7, %LGV7
  %C6 = fcmp ult double %B, %L1
  store i1 %C, ptr %G, align 1
  store double %B, ptr @G.8, align 8
  %G14 = getelementptr <8 x i8>, ptr %A3, i1 %C3
  %C4 = fcmp uno double %B, %L7
  %C5 = fcmp ogt double %a, %B
  %C15 = icmp ule i16 %B7, %L3
  %B6 = fdiv double %a, +inf
  %1 = fptoui double %B6 to i8
  store i1 %C4, ptr %G14, align 1
  store i1 %C5, ptr @G.15, align 1
  %B9 = fmul double %a, 4.200000e+01
  %B3 = and i1 %C3, %C8
  store i1 %C6, ptr %A8, align 1
  store i1 %B3, ptr @G.5, align 1
  store i16 %B7, ptr %G14, align 2
  store double %B9, ptr poison, align 8
  store i1 %C15, ptr %A8, align 1
  store i64 %B20, ptr %G14, align 4
  ret i8 %1

T:                                                ; preds = %T, %BB11
  %2 = phi double [ %L1, %T ], [ %a, %BB11 ]
  %G5 = getelementptr double, ptr %A3, i1 %C8
  %LGV = load double, ptr @G.22, align 8
  %B8 = frem double %LGV, %L1
  %G7 = getelementptr i32, ptr %A, i1 false
  %L4 = load i128, ptr %G7, align 4
  %C12 = fcmp ord double %L1, 0.000000e+00
  %L = load i1, ptr %A, align 1
  %C11 = icmp ugt i128 %B17, %L4
  %C13 = fcmp oeq double %a, %L7
  %B4 = shl i1 %L, %L
  %B1 = or i1 %L, %C
  store i1 %B4, ptr %A5, align 1
  store ptr %G7, ptr %A8, align 8
  %C10 = fcmp olt double %a, 4.940660e-324
  %C9 = fcmp une double %a, %LGV
  %B16 = fmul double %a, %a
  store i1 %C10, ptr poison, align 1
  store i1 %C12, ptr %A8, align 1
  store i1 %C9, ptr @G.5, align 1
  store i1 %C11, ptr @G.23, align 1
  store double %B16, ptr @G.22, align 8
  store i1 %C13, ptr poison, align 1
  store double %2, ptr %G7, align 8
  store double %B8, ptr @G.22, align 8
  store i1 %C17, ptr %A8, align 1
  store ptr %G5, ptr %G7, align 8
  store double %B16, ptr %A8, align 8
  br i1 %B1, label %T, label %BB

F:                                                ; preds = %BB11
  %C19 = icmp ugt i128 %B17, -1
  %C7 = fcmp false double +qnan, %a
  %B2 = srem <4 x i32> zeroinitializer, splat (i32 42)
  %C2 = icmp uge i1 %C8, false
  %B5 = or i1 %C, %C2
  %G17 = getelementptr i1, ptr %A5, i1 %C8
  %L16 = load i128, ptr %G17, align 4
  store <4 x i32> %B2, ptr poison, align 16
  %G18 = getelementptr ptr, ptr %A5, i128 %L16
  store i1 %B5, ptr @G, align 1
  store i1 %C19, ptr %G12, align 1
  store i1 %C7, ptr %G18, align 1
  store ptr %G17, ptr poison, align 8
  br label %BB

SW_D:                                             ; preds = %0
  %C14 = fcmp ogt double %a, 4.940660e-324
  store i1 %C14, ptr %A8, align 1
  br label %BB6

SW_C:                                             ; preds = %0
  %C16 = fcmp ule double %a, %a
  %C21 = icmp sge i1 %C8, %C16
  %C18 = fcmp ole double %a, %L7
  store i1 %C18, ptr poison, align 1
  store i1 %C16, ptr @G.6, align 1
  store i1 %C21, ptr %A22, align 1
  br label %BB6

T12:                                              ; preds = %BB6
  %B11 = shl i16 %B10, -1
  store i16 %B11, ptr @G.34, align 2
  br label %BB11

F13:                                              ; preds = %BB6
  %B12 = sub i16 %B10, %B10
  %LGV15 = load i8, ptr @G.33, align 1
  store i16 %B12, ptr %A8, align 2
  ret i8 %LGV15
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
