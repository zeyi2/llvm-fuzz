; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+m,+zba,+zdinx,+xtheadba -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i16 0
@G.1 = global i1 false
@G.2 = global i1 false
@G.3 = global i256 -57896044618658097711785492504343953926634992332820282019728792003956564819968
@G.4 = global <2 x i64> zeroinitializer
@G.5 = global i8 16

; Function Attrs: minsize nounwind
declare i32 @testsize1(i32) #0

; Function Attrs: minsize nounwind
define i32 @testsize2(i32 %x) #0 {
entry:
  %A15 = alloca i1, align 1
  store i1 false, ptr %A15, align 1
  %A13 = alloca i1, align 1
  store i1 true, ptr %A13, align 1
  %A12 = alloca i1, align 1
  store i1 true, ptr %A12, align 1
  %LGV5 = load i8, ptr @G.5, align 1
  %LGV4 = load <2 x i64>, ptr @G.4, align 16
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  switch i8 %LGV5, label %SW_D [
    i8 18, label %SW_C
    i8 113, label %SW_C6
    i8 -115, label %SW_C7
    i8 -116, label %SW_C8
    i8 -24, label %SW_C9
    i8 116, label %SW_C10
    i8 -42, label %SW_C11
  ]

BB:                                               ; preds = %SW_C10, %SW_C9, %SW_C8, %SW_C7, %SW_C6, %SW_C, %SW_D
  %LGV = load i16, ptr @G, align 2
  %C = icmp ne i16 1, %LGV
  %div = sdiv i32 %x, 33
  %C2 = icmp ugt i64 4294967296, 0
  %B = shl <2 x i64> splat (i64 42), %LGV4
  store i1 %C, ptr @G.1, align 1
  %C1 = icmp slt i16 %LGV, -1
  store i1 %C1, ptr @G.2, align 1
  %C3 = icmp sle i1 %C2, %C
  %G = getelementptr <4 x i32>, ptr %A, i16 %LGV
  store i1 %C2, ptr %G, align 1
  store i1 %C3, ptr @G.2, align 1
  store <2 x i64> %B, ptr poison, align 16
  ret i32 %div

SW_D:                                             ; preds = %entry
  br label %BB

SW_C:                                             ; preds = %entry
  br label %BB

SW_C6:                                            ; preds = %SW_C6, %entry
  %L = load i1, ptr %A12, align 1
  br i1 %L, label %SW_C6, label %BB

SW_C7:                                            ; preds = %SW_C7, %entry
  %L14 = load i1, ptr %A13, align 1
  br i1 %L14, label %SW_C7, label %BB

SW_C8:                                            ; preds = %entry
  br label %BB

SW_C9:                                            ; preds = %SW_C9, %entry
  %L16 = load i1, ptr %A15, align 1
  br i1 %L16, label %BB, label %SW_C9

SW_C10:                                           ; preds = %entry
  br label %BB

SW_C11:                                           ; preds = %entry
  ret i32 1
}

; Function Attrs: minsize nounwind
declare i32 @testsize3(i32) #0

; Function Attrs: minsize nounwind
declare i32 @testsize4(i32) #0

; Function Attrs: minsize nounwind
declare i128 @i128_sdiv(i128) #0

; Function Attrs: minsize nounwind
define i256 @i256_sdiv(i256 %arg0) #0 {
  %LGV = load i256, ptr @G.3, align 4
  %B5 = srem i16 256, 0
  %B1 = mul i256 %arg0, %arg0
  store i256 %B1, ptr poison, align 4
  %B2 = xor i256 %arg0, %LGV
  %B = and i256 %B1, %B2
  store i16 %B5, ptr poison, align 2
  ret i256 %B
}

attributes #0 = { minsize nounwind }
