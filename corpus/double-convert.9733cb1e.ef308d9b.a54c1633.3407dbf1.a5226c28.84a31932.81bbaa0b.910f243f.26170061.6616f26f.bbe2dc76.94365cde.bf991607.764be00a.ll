; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zicond,+zicsr,+zvkb -O2 -code-model=medium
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
@G.20 = global i1 true
@G.21 = global <4 x float> splat (float 1.000000e+00)
@G.22 = global double +inf
@G.23 = global double 4.200000e+01
@G.24 = global ptr poison
@G.25 = global i1 false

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
  %A16 = alloca i128, align 8
  store i128 170141183460469231731687303715884105727, ptr %A16, align 4
  %A9 = alloca i32, align 4
  store i32 2147483647, ptr %A9, align 4
  %A8 = alloca i16, align 2
  store i16 42, ptr %A8, align 2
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
  %L9 = load i16, ptr %A8, align 2
  switch i16 %L9, label %SW_D10 [
    i16 2634, label %SW_C23
    i16 9849, label %SW_C24
  ]

BB3:                                              ; preds = %SW_C24, %SW_C23, %SW_D10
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

BB:                                               ; preds = %SW_C6, %BB8, %SW_C4, %SW_C3, %BB5, %SW_D
  %1 = phi <4 x i32> [ zeroinitializer, %SW_C6 ], [ %LGV, %BB8 ], [ splat (i32 1), %SW_C4 ], [ splat (i32 42), %SW_C3 ], [ %LGV, %BB5 ], [ splat (i32 -1), %SW_D ]
  store <4 x i32> %1, ptr @G.17, align 16
  %C7 = fcmp ugt double %a, %LGV2
  store i1 %C7, ptr %A7, align 1
  ret i32 %0

SW_D:                                             ; preds = %BB3
  %C3 = fcmp false double %a, %LGV2
  store i1 %C3, ptr @G.6, align 1
  store i1 %C3, ptr @G.15, align 1
  br label %BB

SW_C:                                             ; preds = %BB3
  %L7 = load i16, ptr %A6, align 2
  store i16 %L7, ptr @G.19, align 2
  switch i16 %L7, label %SW_D8 [
    i16 10452, label %SW_C10
  ]

BB5:                                              ; preds = %BB1
  br label %BB

SW_C3:                                            ; preds = %SW_C3, %BB3
  %LGV10 = load i1, ptr @G.6, align 1
  %B = shl i32 %LGV1, 42
  store i32 %B, ptr %A1, align 4
  br i1 %LGV10, label %SW_C3, label %BB

SW_C4:                                            ; preds = %BB3
  br label %BB

SW_C5:                                            ; preds = %BB3
  %LGV11 = load i32, ptr @G.18, align 4
  store i32 %LGV11, ptr %A5, align 4
  switch i32 %LGV11, label %SW_D12 [
    i32 -637726224, label %SW_C18
    i32 -608985386, label %SW_C19
    i32 1750926745, label %SW_C20
    i32 1952821646, label %SW_C21
    i32 1180934287, label %SW_C22
  ]

BB8:                                              ; preds = %BB2, %BB7, %SW_C18, %BB31
  br label %BB

SW_C6:                                            ; preds = %SW_C6, %BB3
  %C9 = fcmp one double %a, f0x7FEFFFFFFFFFFFFF
  br i1 %C9, label %BB, label %SW_C6

SW_C7:                                            ; preds = %BB3
  %LGV3 = load i16, ptr @G.11, align 2
  %C4 = icmp slt i16 1, %LGV3
  store i1 %C4, ptr %A1, align 1
  %G = getelementptr i16, ptr %A10, i1 false
  store ptr %G, ptr @G.24, align 8
  ret i32 %0

SW_C8:                                            ; preds = %BB3
  %LGV14 = load i128, ptr @G.13, align 4
  %LGV15 = load <4 x float>, ptr @G.21, align 16
  %L17 = load i128, ptr %A16, align 4
  switch i128 %L17, label %SW_D18 [
    i128 10508735524419611522, label %SW_C39
    i128 692618948195559932, label %SW_C40
    i128 6509028616356770322, label %SW_C41
  ]

BB9:                                              ; preds = %SW_C41, %SW_C40, %SW_C39, %SW_D18
  %C16 = fcmp false <4 x float> splat (float +qnan), %LGV15
  %LGV12 = load i32, ptr @G.7, align 4
  %C11 = icmp ult i32 %LGV12, %0
  store i1 %C11, ptr %A6, align 1
  store <4 x i1> %C16, ptr @G.1, align 1
  ret i32 %LGV12

SW_C9:                                            ; preds = %BB3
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

BB1:                                              ; preds = %SW_C17, %SW_C16, %SW_C14, %BB4, %SW_C12, %BB18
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
  %B18 = mul i1 %LGV9, %C
  store i1 %B18, ptr %A5, align 1
  br label %BB1

SW_C13:                                           ; preds = %BB6
  %B17 = xor <2 x i64> zeroinitializer, splat (i64 42)
  %L10 = load i32, ptr %A9, align 4
  switch i32 %L10, label %SW_D11 [
    i32 916374314, label %SW_C25
    i32 -1052552938, label %SW_C26
    i32 -602301527, label %SW_C27
    i32 -1630804497, label %SW_C28
    i32 -1146082413, label %SW_C29
  ]

BB4:                                              ; preds = %SW_C29, %SW_C27, %SW_C26, %SW_C25, %SW_D11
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
  br label %BB1

SW_C17:                                           ; preds = %BB6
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
  br label %BB6

SW_D12:                                           ; preds = %SW_C5
  %C8 = fcmp ult double %a, 0.000000e+00
  switch i1 %C8, label %SW_D32 [
    i1 false, label %SW_C33
    i1 true, label %SW_C34
  ]

BB31:                                             ; preds = %SW_C34, %SW_C33
  store i1 %C8, ptr %A5, align 1
  br label %BB8

SW_C18:                                           ; preds = %SW_C5
  br label %BB8

SW_C19:                                           ; preds = %BB7, %SW_C5
  %LGV8 = load i32, ptr @G.18, align 4
  %L24 = load i1, ptr %A23, align 1
  store i1 %L24, ptr @G.5, align 1
  switch i32 %LGV11, label %SW_D9 [
    i32 -2010350253, label %SW_C30
    i32 1433036464, label %SW_C31
    i32 1515980299, label %SW_C32
    i32 -1001377520, label %SW_C35
    i32 -1853958199, label %SW_C36
    i32 2105768214, label %SW_C37
    i32 -868288369, label %SW_C38
  ]

BB7:                                              ; preds = %BB40, %SW_C37, %SW_C35, %SW_C32, %SW_D9
  br i1 %L24, label %SW_C19, label %BB8

SW_C20:                                           ; preds = %SW_C5
  ret i32 %0

SW_C21:                                           ; preds = %SW_C5
  ret i32 %0

SW_C22:                                           ; preds = %SW_C22, %SW_C5
  br i1 false, label %SW_C22, label %BB2

BB2:                                              ; preds = %SW_C22
  br label %BB8

SW_D10:                                           ; preds = %SW_D10, %start
  %B43 = mul i128 42, 0
  store i128 %B43, ptr %A16, align 4
  br i1 %C, label %SW_D10, label %BB3

SW_C23:                                           ; preds = %start
  br label %BB3

SW_C24:                                           ; preds = %start
  br label %BB3

SW_D11:                                           ; preds = %SW_C13
  br label %BB4

SW_C25:                                           ; preds = %SW_C25, %SW_C13
  br i1 %C, label %BB4, label %SW_C25

SW_C26:                                           ; preds = %SW_C13
  br label %BB4

SW_C27:                                           ; preds = %SW_C13
  br label %BB4

SW_C28:                                           ; preds = %SW_C13
  ret i32 0

SW_C29:                                           ; preds = %SW_C29, %SW_C13
  br i1 %LGV9, label %SW_C29, label %BB4

SW_D32:                                           ; preds = %SW_D12
  ret i32 %LGV1

SW_C33:                                           ; preds = %SW_D12
  br label %BB31

SW_C34:                                           ; preds = %SW_D12
  br label %BB31

SW_D9:                                            ; preds = %SW_C19
  br label %BB7

SW_C30:                                           ; preds = %SW_C19
  ret i32 1

SW_C31:                                           ; preds = %SW_C19
  ret i32 %LGV11

SW_C32:                                           ; preds = %SW_C19
  br label %BB7

SW_C35:                                           ; preds = %SW_C19
  br label %BB7

SW_C36:                                           ; preds = %SW_C19
  ret i32 2147483647

SW_C37:                                           ; preds = %SW_C19
  br label %BB7

SW_C38:                                           ; preds = %BB40, %SW_C19
  switch i8 %L, label %SW_D41 [
    i8 26, label %SW_C42
    i8 -100, label %SW_C43
    i8 -8, label %SW_C44
    i8 -44, label %SW_C45
    i8 -31, label %SW_C46
    i8 -118, label %SW_C47
    i8 -58, label %SW_C48
    i8 95, label %SW_C49
  ]

BB40:                                             ; preds = %SW_C49, %SW_C48, %SW_C47, %SW_C46, %SW_C45, %SW_D41
  br i1 %C, label %SW_C38, label %BB7

SW_D41:                                           ; preds = %SW_C38
  br label %BB40

SW_C42:                                           ; preds = %SW_C38
  ret i32 %LGV8

SW_C43:                                           ; preds = %SW_C38
  ret i32 %LGV11

SW_C44:                                           ; preds = %SW_C38
  ret i32 65536

SW_C45:                                           ; preds = %SW_C38
  br label %BB40

SW_C46:                                           ; preds = %SW_C38
  br label %BB40

SW_C47:                                           ; preds = %SW_C38
  br label %BB40

SW_C48:                                           ; preds = %SW_C38
  br label %BB40

SW_C49:                                           ; preds = %SW_C38
  br label %BB40

SW_D18:                                           ; preds = %SW_C8
  br label %BB9

SW_C39:                                           ; preds = %SW_C39, %SW_C8
  br i1 %C, label %SW_C39, label %BB9

SW_C40:                                           ; preds = %SW_C8
  br label %BB9

SW_C41:                                           ; preds = %SW_C8
  %C42 = icmp ugt i128 %LGV14, 170141183460469231731687303715884105727
  store i1 %C42, ptr @G.25, align 1
  br label %BB9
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
  store i1 poison, ptr %A10, align 1
  %LGV2 = load double, ptr @G.23, align 8
  %LGV = load double, ptr @G.22, align 8
  %A5 = alloca i1, align 1
  %L8 = load half, ptr %A5, align 2
  %L7 = load double, ptr %A5, align 8
  %C8 = fcmp uno double %a, %L7
  %C10 = fcmp une half %L8, 0.000000e+00
  store i1 poison, ptr %A5, align 1
  %A3 = alloca i1, align 1
  %L1 = load double, ptr %A3, align 8
  store i1 poison, ptr %A3, align 1
  %G = getelementptr ptr, ptr %A5, i64 -1
  %A = alloca i1, align 1
  store i1 false, ptr %A, align 1
  %C6 = fcmp ule double %a, %LGV2
  %B7 = frem double %a, %LGV
  %G13 = getelementptr ptr, ptr %A5, i1 %C8
  %C = fcmp true double %B7, 4.940660e-324
  %C3 = fcmp ole double %a, %L1
  store i1 %C3, ptr poison, align 1
  %C15 = fcmp true double %a, %a
  store i1 %C8, ptr %G, align 1
  store i1 %C10, ptr %G, align 1
  store ptr %G13, ptr @G.24, align 8
  br i1 %C15, label %T, label %F

BB:                                               ; preds = %F, %T
  %B = fdiv double %a, %a
  store i1 %C, ptr %G, align 1
  %C7 = fcmp olt double %B7, %B
  store double %B, ptr @G.8, align 8
  %B6 = fdiv double %a, +inf
  %C5 = icmp eq i1 %C, true
  %C4 = fcmp false double %B6, %L1
  %C2 = fcmp oeq float f0x7F7FFFFF, 4.200000e+01
  %1 = fptoui double %B6 to i8
  store i1 %C2, ptr %A3, align 1
  store i1 %C4, ptr %A5, align 1
  store i1 %C5, ptr %A5, align 1
  store i1 %C7, ptr poison, align 1
  ret i8 %1

T:                                                ; preds = %T, %0
  %C9 = fcmp true double %a, %B7
  %L = load i1, ptr %A, align 1
  %B8 = and i1 %L, %C6
  %B4 = shl i1 %L, %L
  %B1 = or i1 %L, %C
  store i1 %B4, ptr %A5, align 1
  store i1 %B4, ptr @G.6, align 1
  %B9 = add i1 %C8, %B4
  store i1 %B8, ptr %A5, align 1
  store i1 %B9, ptr poison, align 1
  store i1 %C9, ptr %A10, align 1
  br i1 %B1, label %T, label %BB

F:                                                ; preds = %0
  %B2 = srem <4 x i32> zeroinitializer, splat (i32 42)
  %B5 = or i1 %C, %C3
  %C1 = icmp ult i16 -32768, 1
  store <4 x i32> %B2, ptr poison, align 16
  %G1 = getelementptr i1, ptr %A5, i1 %C1
  store i1 %B5, ptr @G, align 1
  store i1 %B5, ptr @G.20, align 1
  store i1 %C1, ptr %A5, align 1
  store ptr %G1, ptr @G.24, align 8
  %B11 = urem i1 %C1, %C8
  store i1 %B11, ptr %A10, align 1
  br label %BB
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
