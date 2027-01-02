; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+m,+zhinx,+a,+zba -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i128 0
@G.1 = global i64 -1
@G.2 = global i1 true
@G.3 = global i128 -1
@G.4 = global i1 true
@G.5 = global i1 false
@G.6 = global i8 0
@G.7 = global ptr poison
@G.8 = global <4 x i32> splat (i32 2147483647)

; Function Attrs: nounwind
define i64 @udiv_i64(i64 %x, i64 %y) #0 {
  %LGV3 = load <4 x i32>, ptr @G.8, align 16
  %C = icmp ule i64 %x, -1
  %LGV = load i64, ptr @G.1, align 4
  %C4 = icmp sle <4 x i32> splat (i32 -1), %LGV3
  %B = sdiv i64 %LGV, 9223372036854775807
  %res = udiv exact i64 %x, %y
  %B1 = and i1 true, false
  store i64 %B, ptr poison, align 4
  %C2 = icmp sle i64 %LGV, 0
  store i1 %B1, ptr poison, align 1
  store i1 %C, ptr @G.2, align 1
  store i1 %C2, ptr @G.4, align 1
  store <4 x i1> %C4, ptr poison, align 1
  ret i64 %res
}

; Function Attrs: nounwind
declare i65 @udiv_i65(i65, i65) #0

; Function Attrs: nounwind
define i128 @udiv_i128(i128 %x, i128 %y) #0 {
  %A11 = alloca i1, align 1
  store i1 true, ptr %A11, align 1
  %LGV4 = load i8, ptr @G.6, align 1
  %A = alloca i128, align 8
  store i128 poison, ptr %A, align 4
  %LGV1 = load i1, ptr @G.2, align 1
  %LGV = load i128, ptr @G, align 4
  %B5 = shl i128 %y, %LGV
  store i128 %B5, ptr %A, align 4
  switch i8 %LGV4, label %SW_D5 [
    i8 82, label %SW_C6
    i8 -59, label %SW_C7
    i8 120, label %SW_C8
    i8 55, label %SW_C9
  ]

BB1:                                              ; preds = %SW_C9, %SW_C8, %SW_C6
  switch i1 %LGV1, label %SW_D [
    i1 false, label %SW_C
    i1 true, label %SW_C2
  ]

BB:                                               ; preds = %SW_C2, %SW_C
  %res = udiv i128 %x, %y
  %B = srem i128 %LGV, %x
  %B7 = urem i128 %x, %x
  store i128 %B, ptr @G, align 4
  store i128 %B7, ptr %A, align 4
  ret i128 %res

SW_D:                                             ; preds = %BB1
  %LGV3 = load i128, ptr @G.3, align 4
  %C1 = icmp sgt i128 %LGV, %x
  store i1 %C1, ptr @G.4, align 1
  ret i128 %LGV3

SW_C:                                             ; preds = %BB1
  %LGV2 = load i1, ptr @G.5, align 1
  %C = icmp eq i128 %B5, -170141183460469231731687303715884105728
  %B3 = udiv i1 %C, %LGV2
  store i1 %B3, ptr @G.2, align 1
  br label %BB

SW_C2:                                            ; preds = %BB1
  %B6 = srem i128 %LGV, -170141183460469231731687303715884105728
  store i128 %B6, ptr %A, align 4
  br label %BB

SW_D5:                                            ; preds = %0
  %G = getelementptr i128, ptr %A, i1 %LGV1
  store ptr %G, ptr @G.7, align 8
  ret i128 170141183460469231731687303715884105727

SW_C6:                                            ; preds = %SW_C6, %0
  %L = load i1, ptr %A11, align 1
  br i1 %L, label %SW_C6, label %BB1

SW_C7:                                            ; preds = %0
  ret i128 %B5

SW_C8:                                            ; preds = %0
  br label %BB1

SW_C9:                                            ; preds = %0
  br label %BB1
}

; Function Attrs: nounwind
define i129 @udiv_i129(i129 %x, i129 %y) #0 {
  %B1 = mul i129 %y, %y
  %B = lshr i129 %B1, %x
  %C1 = icmp eq i32 -1, 0
  store i1 %C1, ptr @G.4, align 1
  %C2 = icmp ult i129 %x, %x
  store i1 %C2, ptr poison, align 1
  ret i129 %B
}

attributes #0 = { nounwind }
