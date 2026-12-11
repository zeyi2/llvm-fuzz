; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zfh,+zvkb,+zbkb,+zicsr -O1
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
@G.26 = global i1 true
@G.27 = global <4 x i32> splat (i32 -1)
@G.28 = global ptr poison
@G.29 = global i128 18446744073709551616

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
  %A38 = alloca i32, align 4
  store i32 2147483647, ptr %A38, align 4
  %A34 = alloca i1, align 1
  store i1 false, ptr %A34, align 1
  %A23 = alloca i1, align 1
  %A9 = alloca ptr, align 8
  %A7 = alloca i1, align 1
  %LGV = load <4 x i32>, ptr @G.2, align 16
  %A25 = alloca i1, align 1
  %A = alloca <4 x i32>, align 16
  %A13 = alloca i1, align 1
  %0 = tail call i32 @llvm.fptoui.sat.i32.f64(double %a)
  store i1 poison, ptr %A13, align 1
  %LGV2 = load double, ptr @G.4, align 8
  %A14 = alloca i1, align 1
  %A2 = alloca <4 x i1>, align 1
  store <4 x i32> poison, ptr %A2, align 16
  %C = fcmp une double %a, %LGV2
  %A19 = alloca <4 x i32>, align 16
  %A17 = alloca <4 x i32>, align 16
  store <4 x i32> poison, ptr %A19, align 16
  store i1 %C, ptr @G.5, align 1
  %LGV1 = load i32, ptr @G.3, align 4
  %A18 = alloca i1, align 1
  store i1 true, ptr %A25, align 1
  %I = insertelement <4 x i32> %LGV, i32 %LGV1, i1 false
  %L = load i8, ptr %A, align 1
  %A10 = alloca i1, align 1
  store i1 true, ptr %A14, align 1
  %A24 = alloca i1, align 1
  store <4 x i32> poison, ptr %A17, align 16
  %A11 = alloca i1, align 1
  %A6 = alloca i16, align 2
  store i16 256, ptr %A6, align 2
  store <4 x i32> %I, ptr %A, align 16
  store <4 x i1> poison, ptr %A2, align 1
  store i1 true, ptr %A23, align 1
  store i1 false, ptr %A10, align 1
  store i1 false, ptr %A11, align 1
  store i1 poison, ptr %A24, align 1
  store i1 poison, ptr %A7, align 1
  store i1 false, ptr %A18, align 1
  %A16 = alloca i1, align 1
  %A5 = alloca i32, align 4
  %A15 = alloca i1, align 1
  store i1 true, ptr %A16, align 1
  %A1 = alloca i32, align 4
  store i32 poison, ptr %A1, align 4
  store i32 poison, ptr %A5, align 4
  store ptr poison, ptr %A9, align 8
  store i1 poison, ptr %A15, align 1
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

BB:                                               ; preds = %SW_C6, %BB8, %SW_C4, %SW_C3, %BB2, %BB3
  %1 = phi <4 x i32> [ zeroinitializer, %SW_C6 ], [ %LGV, %BB8 ], [ splat (i32 1), %SW_C4 ], [ splat (i32 42), %SW_C3 ], [ %LGV, %BB2 ], [ splat (i32 -1), %BB3 ]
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

BB3:                                              ; preds = %BB9, %BB12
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
  %C10 = fcmp oeq double %a, %LGV2
  store i1 %C10, ptr @G.12, align 1
  store i1 %C10, ptr @G.22, align 1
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
  store i1 %LGV10, ptr poison, align 1
  br i1 %LGV10, label %SW_C3, label %BB

SW_C4:                                            ; preds = %start
  %B19 = ashr <4 x i32> splat (i32 42), splat (i32 2147483647)
  store <4 x i32> %B19, ptr %A13, align 16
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
  %C20 = fcmp ole double %a, %a
  store i1 %C20, ptr poison, align 1
  br label %BB

SW_C6:                                            ; preds = %SW_C6, %start
  %C9 = fcmp one double %a, f0x7FEFFFFFFFFFFFFF
  br i1 %C9, label %BB, label %SW_C6

SW_C7:                                            ; preds = %start
  %LGV3 = load i16, ptr @G.11, align 2
  %G1 = getelementptr double, ptr %A1, i8 %L
  %C4 = icmp slt i16 1, %LGV3
  store i1 %C4, ptr %A1, align 1
  store ptr %G1, ptr @G.28, align 8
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
  %L11 = load i1, ptr %A10, align 1
  %B9 = shl <2 x i64> splat (i64 1), splat (i64 9223372036854775807)
  store i1 %C2, ptr poison, align 1
  store i1 %LGV9, ptr poison, align 1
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

BB1:                                              ; preds = %SW_C17, %SW_C16, %SW_C14, %SW_C13, %SW_C12, %BB18
  %B4 = shl i1 %L11, %C5
  store i1 %B4, ptr @G, align 1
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
  %LGV4 = load <8 x i8>, ptr @G.23, align 8
  %LGV13 = load <2 x i64>, ptr @G.16, align 16
  %LGV20 = load i128, ptr @G.13, align 4
  %B15 = sub <2 x i64> zeroinitializer, %LGV13
  %C21 = icmp sge i128 42, %LGV20
  store i1 %C21, ptr %A6, align 1
  %B5 = shl <8 x i8> splat (i8 -1), %LGV4
  store <2 x i64> %B15, ptr @G.16, align 16
  store <8 x i8> %B5, ptr %A9, align 8
  store <8 x i8> %LGV4, ptr poison, align 8
  br i1 %C, label %SW_D2, label %BB1

SW_C11:                                           ; preds = %BB6
  ret i32 42

SW_C12:                                           ; preds = %BB6
  br label %BB1

SW_C13:                                           ; preds = %BB6
  store <2 x i64> %B9, ptr %A7, align 16
  br label %BB1

SW_C14:                                           ; preds = %BB6
  %LGV21 = load double, ptr @G.25, align 8
  %C1 = fcmp ugt <4 x float> splat (float +qnan), splat (float +qnan)
  store <4 x i1> %C1, ptr %A2, align 1
  store <4 x i1> %C1, ptr poison, align 1
  %C22 = fcmp false double %a, %LGV21
  store i1 %C22, ptr %A24, align 1
  br label %BB1

SW_C15:                                           ; preds = %BB6
  ret i32 42

SW_C16:                                           ; preds = %BB6
  br label %BB1

SW_C17:                                           ; preds = %BB6
  %C12 = fcmp true double %a, %LGV2
  store i1 %C12, ptr %A13, align 1
  br label %BB1

T:                                                ; preds = %SW_D2
  %C6 = fcmp oeq double %a, %LGV2
  %C23 = icmp ule i1 %C2, true
  store i1 %C6, ptr %A7, align 1
  store i1 %C6, ptr %A5, align 1
  store i1 %C23, ptr %A19, align 1
  store i1 %C6, ptr %A34, align 1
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
  br label %BB8

SW_C18:                                           ; preds = %SW_C5
  br label %BB8

SW_C19:                                           ; preds = %SW_C19, %SW_C5
  %C14 = fcmp olt double %a, %a
  %L24 = load i1, ptr %A10, align 1
  store i1 %L24, ptr @G.5, align 1
  br i1 %C14, label %SW_C19, label %BB8

SW_C20:                                           ; preds = %SW_C5
  %C36 = fcmp ole double %a, %LGV2
  store i1 %C36, ptr %A34, align 1
  ret i32 %0

SW_C21:                                           ; preds = %SW_C5
  ret i32 %0

SW_C22:                                           ; preds = %SW_C5
  br label %BB8

SW_D3:                                            ; preds = %SW_D3, %BB10
  %L26 = load i1, ptr %A25, align 1
  br i1 %L26, label %SW_D3, label %BB2

SW_C23:                                           ; preds = %BB10
  %L12 = load i1, ptr %A11, align 1
  store i1 %L12, ptr @G.12, align 1
  %L39 = load i32, ptr %A38, align 4
  switch i32 %L39, label %SW_D40 [
    i32 -230985864, label %SW_C41
    i32 -1556574883, label %SW_C42
    i32 1688798969, label %SW_C43
    i32 -913722757, label %SW_C44
    i32 -95696685, label %SW_C45
  ]

BB37:                                             ; preds = %SW_C45, %SW_C44, %SW_C41, %SW_D40
  br i1 %L12, label %T8, label %F9

BB7:                                              ; preds = %F9, %T8
  br label %BB2

SW_C24:                                           ; preds = %BB10
  ret i32 %0

SW_D4:                                            ; preds = %SW_D
  br i1 %C3, label %T13, label %F14

BB12:                                             ; preds = %BB16, %T13
  %B20 = fadd double %a, +inf
  store double %B20, ptr poison, align 8
  br label %BB3

SW_C25:                                           ; preds = %SW_D
  %G = getelementptr ptr, ptr %A11, i32 %0
  store ptr %G, ptr %A9, align 8
  br i1 %C, label %T5, label %F6

BB4:                                              ; preds = %T5
  br i1 %C15, label %T10, label %F11

BB9:                                              ; preds = %F11, %T10
  %C8 = icmp sgt i8 0, %L
  store i1 %C8, ptr poison, align 1
  store i1 %C8, ptr %G, align 1
  br label %BB3

T5:                                               ; preds = %SW_C25
  %C15 = fcmp ugt double +qnan, %a
  store i1 %C15, ptr @G.26, align 1
  br label %BB4

F6:                                               ; preds = %SW_C25
  %L15 = load i1, ptr %A14, align 1
  br i1 %L15, label %T12, label %F13

BB11:                                             ; preds = %F13, %T12
  ret i32 42

T8:                                               ; preds = %BB37
  br label %BB7

F9:                                               ; preds = %BB37
  %B16 = ashr <4 x i32> %B23, %I
  store <4 x i32> %B16, ptr %A17, align 16
  %C26 = icmp ult <4 x i32> %B16, %B16
  store <4 x i1> %C26, ptr %A24, align 1
  %B25 = mul <8 x i8> splat (i8 127), splat (i8 1)
  store <8 x i8> %B25, ptr %A23, align 8
  br label %BB7

T10:                                              ; preds = %T10, %BB4
  %L17 = load i1, ptr %A16, align 1
  br i1 %L17, label %T10, label %BB9

F11:                                              ; preds = %BB4
  br label %BB9

T12:                                              ; preds = %F6
  br label %BB11

F13:                                              ; preds = %F6
  %G7 = getelementptr <2 x i64>, ptr %G, i1 false
  %B18 = urem <4 x i32> splat (i32 2147483647), %I
  %B17 = udiv <4 x i32> %B18, %I
  store <4 x i32> %B18, ptr %A19, align 16
  store ptr %G7, ptr %A19, align 8
  store <4 x i32> %B17, ptr @G.27, align 16
  br label %BB11

T13:                                              ; preds = %SW_D4
  br label %BB12

F14:                                              ; preds = %BB16, %SW_D4
  switch i32 %0, label %SW_D17 [
    i32 -1225450456, label %SW_C26
    i32 1483403688, label %SW_C27
    i32 -772478821, label %SW_C28
    i32 -951045198, label %SW_C29
    i32 1637582051, label %SW_C30
    i32 -65152563, label %SW_C31
    i32 -1467392095, label %SW_C32
    i32 -1006603002, label %SW_C33
  ]

BB16:                                             ; preds = %SW_C33, %SW_C31, %SW_C30, %SW_C29, %SW_C28, %SW_C26, %SW_D17
  %L19 = load i1, ptr %A18, align 1
  br i1 %L19, label %F14, label %BB12

SW_D17:                                           ; preds = %F14
  br label %BB16

SW_C26:                                           ; preds = %F14
  br label %BB16

SW_C27:                                           ; preds = %F14
  ret i32 %0

SW_C28:                                           ; preds = %SW_C28, %F14
  %L35 = load i1, ptr %A34, align 1
  store i1 %L35, ptr poison, align 1
  br i1 %L35, label %BB16, label %SW_C28

SW_C29:                                           ; preds = %F14
  br label %BB16

SW_C30:                                           ; preds = %SW_C30, %F14
  br i1 %C3, label %BB16, label %SW_C30

SW_C31:                                           ; preds = %SW_C31, %F14
  br i1 %C13, label %BB16, label %SW_C31

SW_C32:                                           ; preds = %F14
  ret i32 %LGV1

SW_C33:                                           ; preds = %F14
  br label %BB16

SW_D40:                                           ; preds = %SW_C23
  br label %BB37

SW_C41:                                           ; preds = %SW_C23
  br label %BB37

SW_C42:                                           ; preds = %SW_C23
  ret i32 %LGV1

SW_C43:                                           ; preds = %SW_C23
  ret i32 -1

SW_C44:                                           ; preds = %SW_C23
  br label %BB37

SW_C45:                                           ; preds = %SW_C23
  br label %BB37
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
  %A26 = alloca i1, align 1
  store i1 true, ptr %A26, align 1
  %A24 = alloca i1, align 1
  store i1 false, ptr %A24, align 1
  %A13 = alloca ptr, align 8
  store ptr poison, ptr %A13, align 8
  %A20 = alloca i1, align 1
  %L2 = load double, ptr %A20, align 8
  store i1 false, ptr %A20, align 1
  %A18 = alloca i1, align 1
  store i1 true, ptr %A18, align 1
  %A10 = alloca i32, align 4
  %C7 = fcmp uno double %a, %L2
  store i32 0, ptr %A10, align 4
  %C17 = fcmp false double %a, %a
  %A8 = alloca i1, align 1
  store i1 poison, ptr %A8, align 1
  %A2 = alloca i1, align 1
  %L18 = load i64, ptr %A2, align 4
  store i1 poison, ptr %A2, align 1
  %A5 = alloca i1, align 1
  %L11 = load i32, ptr %A10, align 4
  %C21 = icmp sle i64 %L18, 4294967296
  %C10 = fcmp true double %a, %L2
  %C9 = fcmp ogt double %a, %L2
  store i1 %C21, ptr %A5, align 1
  store i1 %C10, ptr poison, align 1
  switch i32 %L11, label %SW_D [
    i32 963814894, label %SW_C
    i32 -1621066724, label %SW_C12
    i32 748811193, label %SW_C13
    i32 2074106448, label %SW_C14
    i32 1894824907, label %SW_C15
    i32 1681323792, label %SW_C16
  ]

BB7:                                              ; preds = %SW_C16, %SW_C13, %SW_C, %SW_D
  %L7 = load double, ptr %A5, align 8
  %C8 = fcmp uno double %a, %L7
  store i1 poison, ptr %A5, align 1
  %A3 = alloca i1, align 1
  %L4 = load i8, ptr %A3, align 1
  %L8 = load double, ptr %A3, align 8
  %L1 = load double, ptr %A3, align 8
  store i1 poison, ptr %A3, align 1
  %B10 = fadd double %L1, %L8
  %G5 = getelementptr double, ptr %A18, i8 %L4
  %G = getelementptr ptr, ptr %A5, i64 -1
  %A = alloca i1, align 1
  store i1 false, ptr %A, align 1
  %C6 = fcmp oeq double %B10, %L1
  %C = fcmp true double %a, 4.940660e-324
  %C3 = fcmp ole double %a, %L1
  store i1 %C3, ptr poison, align 1
  store i1 %C8, ptr %G5, align 1
  br i1 %C, label %T, label %F

BB:                                               ; preds = %BB1, %T
  %B = fdiv double %a, %a
  %C2 = fcmp oeq float f0x7F7FFFFF, 4.200000e+01
  store i1 %C9, ptr %A8, align 1
  store i1 %C, ptr %G, align 1
  %B8 = sub <2 x i64> splat (i64 -9223372036854775808), splat (i64 1)
  %LGV10 = load i1, ptr @G.21, align 1
  store double %B, ptr @G.8, align 8
  store i1 %C2, ptr %A3, align 1
  %B6 = fdiv double %a, +inf
  %1 = fptoui double %B6 to i8
  store <2 x i64> %B8, ptr poison, align 16
  %B11 = shl i1 %C6, %LGV10
  store i1 %B11, ptr @G, align 1
  ret i8 %1

T:                                                ; preds = %T, %BB7
  %C13 = fcmp ogt half 4.200000e+01, 6.550400e+04
  %L = load i1, ptr %A, align 1
  %B4 = shl i1 %L, %L
  %B1 = or i1 %L, %C
  store i1 %B4, ptr %A5, align 1
  %C5 = icmp slt i1 %C13, %L
  store i1 %C5, ptr %A2, align 1
  br i1 %B1, label %T, label %BB

F:                                                ; preds = %BB7
  %C12 = fcmp uge double %a, +inf
  br i1 %C9, label %T2, label %F3

BB1:                                              ; preds = %F3
  %B2 = srem <4 x i32> zeroinitializer, splat (i32 42)
  %B9 = lshr <4 x i32> %B2, %B2
  %B5 = or i1 %C, %C3
  %B7 = srem i1 %B5, false
  %B12 = urem <4 x i32> %B2, zeroinitializer
  store <4 x i32> %B2, ptr poison, align 16
  store i1 %B7, ptr @G, align 1
  %C1 = fcmp oeq double +qnan, +inf
  %B3 = sdiv i1 %C1, %C17
  store i1 %C12, ptr %A2, align 1
  %C4 = fcmp ole float 1.401300e-45, +inf
  store i1 %C4, ptr poison, align 1
  store i1 %B3, ptr @G.22, align 1
  store <4 x i32> %B9, ptr @G.14, align 16
  store <4 x i32> %B12, ptr @G.17, align 16
  br label %BB

SW_D:                                             ; preds = %SW_D, %0
  %L19 = load i1, ptr %A18, align 1
  br i1 %L19, label %SW_D, label %BB7

SW_C:                                             ; preds = %SW_C, %0
  %C14 = icmp eq i128 -170141183460469231731687303715884105728, 18446744073709551616
  %L21 = load i1, ptr %A20, align 1
  store i1 %C14, ptr %A13, align 1
  br i1 %L21, label %SW_C, label %BB7

SW_C12:                                           ; preds = %0
  %LGV = load i128, ptr @G.29, align 4
  switch i128 %LGV, label %SW_D14 [
    i128 4258592993801372000, label %SW_C17
    i128 9386208674647834575, label %SW_C18
    i128 14109299556033299046, label %SW_C19
    i128 2334798970798854224, label %SW_C20
    i128 13811819604629862322, label %SW_C21
    i128 4581572769310551020, label %SW_C22
  ]

BB13:                                             ; preds = %SW_C22, %SW_C20, %SW_C19, %SW_C17
  %C11 = fcmp ult double %a, 4.940660e-324
  store i1 %C11, ptr @G.21, align 1
  %B15 = add i1 %C7, %C7
  store i1 %B15, ptr %A13, align 1
  ret i8 127

SW_C13:                                           ; preds = %0
  %C25 = icmp sle i64 4294967296, -9223372036854775808
  store i1 %C25, ptr poison, align 1
  br label %BB7

SW_C14:                                           ; preds = %0
  %G14 = getelementptr double, ptr %A10, i1 %C9
  %G12 = getelementptr <4 x i32>, ptr %A18, i1 %C7
  %LGV22 = load i8, ptr %G14, align 1
  %G18 = getelementptr double, ptr %G12, i1 %C21
  store ptr %G12, ptr %G18, align 8
  ret i8 %LGV22

SW_C15:                                           ; preds = %0
  %C15 = fcmp false double %a, %L2
  br i1 %C15, label %T16, label %F17

BB15:                                             ; preds = %F17, %T16
  %G2 = getelementptr i64, ptr %A20, i64 9223372036854775807
  store ptr %G2, ptr poison, align 8
  ret i8 1

SW_C16:                                           ; preds = %0
  br label %BB7

T2:                                               ; preds = %F
  ret i8 127

F3:                                               ; preds = %F
  br label %BB1

T16:                                              ; preds = %SW_C15
  br label %BB15

F17:                                              ; preds = %SW_C15
  br label %BB15

SW_D14:                                           ; preds = %SW_C12
  ret i8 1

SW_C17:                                           ; preds = %SW_C17, %SW_C12
  br i1 %C10, label %SW_C17, label %BB13

SW_C18:                                           ; preds = %SW_C12
  %LGV23 = load i8, ptr @G.24, align 1
  ret i8 42

SW_C19:                                           ; preds = %SW_C19, %SW_C12
  %L25 = load i1, ptr %A24, align 1
  br i1 %L25, label %SW_C19, label %BB13

SW_C20:                                           ; preds = %SW_C20, %SW_C12
  %L27 = load i1, ptr %A26, align 1
  br i1 %L27, label %SW_C20, label %BB13

SW_C21:                                           ; preds = %SW_C12
  ret i8 16

SW_C22:                                           ; preds = %SW_C12
  br label %BB13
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
