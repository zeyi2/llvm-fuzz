; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+v,+zvbb,+m -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@bytes = dso_local global [5 x i8] zeroinitializer, align 1
@shorts = dso_local global [5 x i16] zeroinitializer, align 2
@G = global i1 true
@G.1 = global float f0x7F7FFFFF
@G.2 = global half 0.000000e+00
@G.3 = global i1 true
@G.4 = global double +inf
@G.5 = global half +qnan
@G.6 = global i8 0
@G.7 = global <2 x i64> splat (i64 -9223372036854775808)
@G.8 = global <2 x i64> zeroinitializer
@G.9 = global i16 1
@G.10 = global bfloat 0.000000e+00
@G.11 = global <2 x i1> zeroinitializer
@G.12 = global i16 -1
@G.13 = global i32 0
@G.14 = global i16 1

; Function Attrs: nounwind
define dso_local i32 @test_zext_i8() #0 {
entry:
  %LGV4 = load i16, ptr @G.14, align 2
  %A = alloca half, align 2
  store half poison, ptr %A, align 2
  %0 = load i8, ptr @bytes, align 1
  %cmp = icmp eq i8 %0, -120
  %1 = load i8, ptr getelementptr inbounds ([5 x i8], ptr @bytes, i32 0, i32 1), align 1
  %cmp3 = icmp eq i8 %1, 7
  %or.cond = and i1 %cmp, %cmp3
  br i1 %or.cond, label %if.end, label %if.then

if.then:                                          ; preds = %entry
  %LGV3 = load i16, ptr @G.9, align 2
  %B5 = sdiv i16 42, %LGV3
  %LGV2 = load half, ptr @G.5, align 2
  %E = extractelement <4 x float> zeroinitializer, i1 %cmp3
  %B = fdiv half 6.550400e+04, %LGV2
  %C = fcmp olt float %E, %E
  store float %E, ptr @G.1, align 4
  store i1 %C, ptr @G, align 1
  store half %B, ptr %A, align 2
  %B4 = sdiv i1 %or.cond, true
  store i1 %B4, ptr %A, align 1
  %B13 = urem i1 %B4, %or.cond
  store i16 %B5, ptr %A, align 2
  store i1 %B13, ptr %A, align 1
  ret i32 1

if.end:                                           ; preds = %entry
  %2 = phi i16 [ %LGV4, %entry ]
  %LGV6 = load bfloat, ptr @G.10, align 2
  %LGV1 = load <2 x i64>, ptr @G.7, align 16
  %LGV = load i1, ptr @G, align 1
  %C7 = icmp ule <2 x i64> %LGV1, %LGV1
  %B2 = and <2 x i64> splat (i64 42), %LGV1
  store <2 x i64> %B2, ptr @G.8, align 16
  store <2 x i1> %C7, ptr @G.11, align 1
  store i16 %2, ptr poison, align 2
  br i1 %LGV, label %T, label %F

BB:                                               ; preds = %T
  %C11 = icmp ugt i1 false, false
  store i1 %C11, ptr @G, align 1
  ret i32 0

T:                                                ; preds = %if.end
  br label %BB

F:                                                ; preds = %if.end
  %3 = phi bfloat [ %LGV6, %if.end ]
  store bfloat %3, ptr poison, align 2
  %B9 = shl i16 %LGV4, 42
  %E5 = extractelement <vscale x 4 x i1> splat (i1 true), i1 %or.cond
  store i1 %E5, ptr @G.3, align 1
  store i16 %B9, ptr poison, align 2
  ret i32 1
}

; Function Attrs: nounwind
define dso_local i32 @test_zext_i16() #0 {
entry:
  %A2 = alloca i128, align 8
  store i128 0, ptr %A2, align 4
  %A14 = alloca i1, align 1
  store i1 false, ptr %A14, align 1
  %A13 = alloca i1, align 1
  store i1 false, ptr %A13, align 1
  %LGV8 = load i16, ptr @G.12, align 2
  %A = alloca <2 x i64>, align 16
  store <2 x i64> poison, ptr %A, align 16
  %LGV = load half, ptr @G.2, align 2
  %0 = load i16, ptr @shorts, align 2
  %cmp = icmp eq i16 %0, -120
  switch i16 %LGV8, label %SW_D [
    i16 -6207, label %SW_C
    i16 5185, label %SW_C9
    i16 29617, label %SW_C10
    i16 21084, label %SW_C11
    i16 -21920, label %SW_C12
  ]

BB:                                               ; preds = %SW_C12, %SW_C10, %SW_C9, %SW_C
  %L3 = load i128, ptr %A2, align 4
  %B10 = and i1 %cmp, %cmp
  store i1 %B10, ptr %A2, align 1
  switch i128 %L3, label %SW_D4 [
    i128 3403637833737847406, label %SW_C5
    i128 11035751945223082487, label %SW_C6
  ]

BB1:                                              ; preds = %SW_D4
  %C = fcmp false half 4.200000e+01, %LGV
  %or.cond = and i1 %cmp, %C
  br i1 %or.cond, label %if.end, label %if.then

if.then:                                          ; preds = %BB1
  %LGV1 = load double, ptr @G.4, align 8
  %C4 = icmp ule i1 %C, true
  %C2 = fcmp ord double f0x7FEFFFFFFFFFFFFF, %LGV1
  store i1 %C2, ptr @G.3, align 1
  %C3 = icmp ule i1 %C4, false
  %B11 = udiv <4 x i32> splat (i32 1), splat (i32 -2147483648)
  store i1 %C3, ptr @G.3, align 1
  %B7 = urem <2 x i64> zeroinitializer, splat (i64 4294967296)
  store <2 x i64> %B7, ptr %A, align 16
  store <4 x i32> %B11, ptr %A2, align 16
  ret i32 1

if.end:                                           ; preds = %BB1
  %B3 = fsub double +inf, +qnan
  %B = ashr i8 0, 0
  store i8 %B, ptr @G.6, align 1
  store double %B3, ptr @G.4, align 8
  ret i32 0

SW_D:                                             ; preds = %entry
  ret i32 65536

SW_C:                                             ; preds = %SW_C, %entry
  %L = load i1, ptr %A13, align 1
  br i1 %L, label %SW_C, label %BB

SW_C9:                                            ; preds = %entry
  br label %BB

SW_C10:                                           ; preds = %SW_C10, %entry
  %L15 = load i1, ptr %A14, align 1
  br i1 %L15, label %BB, label %SW_C10

SW_C11:                                           ; preds = %entry
  ret i32 -2147483648

SW_C12:                                           ; preds = %entry
  br label %BB

SW_D4:                                            ; preds = %BB
  br label %BB1

SW_C5:                                            ; preds = %BB
  %LGV7 = load i32, ptr @G.13, align 4
  ret i32 %LGV7

SW_C6:                                            ; preds = %BB
  ret i32 42
}

attributes #0 = { nounwind }
