; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+m,+zdinx -O3 -code-model=small
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 false
@G.1 = global i256 42
@G.2 = global i128 42
@G.3 = global <4 x i1> zeroinitializer
@G.4 = global i8 0
@G.5 = global i1 false

; Function Attrs: minsize nounwind
declare i32 @testsize1(i32) #0

; Function Attrs: minsize nounwind
declare i32 @testsize2(i32) #0

; Function Attrs: minsize nounwind
define i32 @testsize3(i32 %x) #0 {
entry:
  %C = icmp ule <4 x i32> splat (i32 -2147483648), splat (i32 2147483647)
  %div = udiv i32 %x, 32
  store <4 x i1> %C, ptr @G.3, align 1
  ret i32 %div
}

; Function Attrs: minsize nounwind
define i32 @testsize4(i32 %x) #0 {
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

BB:                                               ; preds = %SW_C1, %SW_C, %SW_D
  ret i32 %div

SW_D:                                             ; preds = %SW_D, %0
  %L = load i1, ptr %A, align 1
  br i1 %L, label %BB, label %SW_D

SW_C:                                             ; preds = %SW_C, %0
  %LGV2 = load i1, ptr @G.5, align 1
  br i1 %LGV2, label %BB, label %SW_C

SW_C1:                                            ; preds = %0
  br label %BB
}

; Function Attrs: minsize nounwind
define i128 @i128_sdiv(i128 %arg0) #0 {
  %C = icmp ult i128 %arg0, %arg0
  %div = sdiv i128 %arg0, 4
  store i1 %C, ptr poison, align 1
  %B = urem i128 %arg0, 1
  store i128 %B, ptr @G.2, align 4
  ret i128 %div
}

; Function Attrs: minsize nounwind
define i256 @i256_sdiv(i256 %arg0) #0 {
  %B = or i256 %arg0, 1
  %div = sdiv i256 %arg0, 4
  store i256 %B, ptr @G.1, align 4
  ret i256 %div
}

attributes #0 = { minsize nounwind }
