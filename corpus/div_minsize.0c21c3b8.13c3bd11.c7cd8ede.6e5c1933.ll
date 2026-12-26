; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+m,+zdinx,+xtheadba -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 false
@G.1 = global i256 42
@G.2 = global i128 42
@G.3 = global <4 x i1> zeroinitializer
@G.4 = global i8 0
@G.5 = global i1 false
@G.6 = global <4 x float> zeroinitializer
@G.7 = global i8 -128
@G.8 = global i1 true
@G.9 = global ptr poison
@G.10 = global i256 1

; Function Attrs: minsize nounwind
declare i32 @testsize1(i32) #0

; Function Attrs: minsize nounwind
declare i32 @testsize2(i32) #0

; Function Attrs: minsize nounwind
declare i32 @testsize3(i32) #0

; Function Attrs: minsize nounwind
define i32 @testsize4(i32 %x) #0 {
  %A2 = alloca i64, align 8
  store i64 0, ptr %A2, align 4
  %A = alloca i1, align 1
  store i1 false, ptr %A, align 1
  %LGV = load i8, ptr @G.4, align 1
  %div = udiv i32 %x, 33
  %C = icmp sge i32 %div, 65536
  store i1 %C, ptr @G, align 1
  switch i8 %LGV, label %SW_D [
    i8 67, label %SW_C
    i8 -31, label %SW_C1
  ]

BB:                                               ; preds = %BB1, %SW_C, %SW_D
  ret i32 %div

SW_D:                                             ; preds = %SW_D, %0
  %L = load i1, ptr %A, align 1
  br i1 %L, label %BB, label %SW_D

SW_C:                                             ; preds = %SW_C, %0
  %LGV2 = load i1, ptr @G.5, align 1
  br i1 %LGV2, label %BB, label %SW_C

SW_C1:                                            ; preds = %0
  %L3 = load i64, ptr %A2, align 4
  switch i64 %L3, label %SW_D4 [
    i64 -6950746017768444690, label %SW_C5
    i64 -6949661871926139731, label %SW_C6
  ]

BB1:                                              ; preds = %SW_C6, %SW_C5, %SW_D4
  %B = udiv i64 4294967296, 0
  store i64 %B, ptr poison, align 4
  br label %BB

SW_D4:                                            ; preds = %SW_C1
  %B2 = ashr i32 %x, %x
  store i32 %B2, ptr %A2, align 4
  br label %BB1

SW_C5:                                            ; preds = %SW_C1
  br label %BB1

SW_C6:                                            ; preds = %SW_C6, %SW_C1
  br i1 %C, label %BB1, label %SW_C6
}

; Function Attrs: minsize nounwind
declare i128 @i128_sdiv(i128) #0

; Function Attrs: minsize nounwind
define i256 @i256_sdiv(i256 %arg0) #0 {
  %B5 = xor i256 %arg0, %arg0
  %C = icmp sle i256 %arg0, 57896044618658097711785492504343953926634992332820282019728792003956564819967
  %A = alloca i8, align 1
  store i256 %B5, ptr @G.1, align 4
  %LGV = load i8, ptr @G.7, align 1
  store i1 %C, ptr %A, align 1
  %C2 = icmp ule i256 %arg0, 340282366920938463463374607431768211456
  %L1 = load i16, ptr %A, align 2
  %B = lshr i256 %arg0, %arg0
  %B2 = add i8 %LGV, 1
  %B1 = shl i256 %arg0, %arg0
  store i8 %B2, ptr %A, align 1
  %L = load i256, ptr %A, align 4
  %B3 = srem i256 %arg0, %L
  store i8 poison, ptr %A, align 1
  store i256 %B, ptr @G.10, align 4
  %G = getelementptr double, ptr %A, i16 %L1
  store i256 %B3, ptr %G, align 4
  store ptr %G, ptr @G.9, align 8
  store i1 %C2, ptr %G, align 1
  ret i256 %B1
}

attributes #0 = { minsize nounwind }
