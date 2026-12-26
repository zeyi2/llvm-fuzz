; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+m,+zba,+zdinx,+xtheadba,+zihintpause -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i16 0
@G.1 = global i1 false
@G.2 = global i1 false
@G.3 = global i256 0
@G.4 = global i32 0
@G.5 = global ptr poison

; Function Attrs: minsize nounwind
declare i32 @testsize1(i32) #0

; Function Attrs: minsize nounwind
define i32 @testsize2(i32 %x) #0 {
entry:
  %LGV3 = load i32, ptr @G.4, align 4
  %C5 = icmp ne i32 %LGV3, %LGV3
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV = load i16, ptr @G, align 2
  %C = icmp ne i16 1, %LGV
  %B4 = urem i32 %x, %LGV3
  %B = sdiv i32 %x, 0
  %div = sdiv i32 %x, 33
  %C2 = icmp ugt i64 4294967296, 0
  store i1 %C, ptr @G.1, align 1
  %C1 = icmp slt i16 %LGV, -1
  store i1 %C1, ptr @G.2, align 1
  store i1 %C2, ptr %A, align 1
  store i32 %B, ptr poison, align 4
  store i32 %B4, ptr poison, align 4
  store i1 %C5, ptr @G.1, align 1
  ret i32 %div
}

; Function Attrs: minsize nounwind
declare i32 @testsize3(i32) #0

; Function Attrs: minsize nounwind
declare i32 @testsize4(i32) #0

; Function Attrs: minsize nounwind
declare i128 @i128_sdiv(i128) #0

; Function Attrs: minsize nounwind
define i256 @i256_sdiv(i256 %arg0) #0 {
  %A10 = alloca i256, align 8
  store i256 poison, ptr %A10, align 4
  %A = alloca i128, align 8
  store i128 -1, ptr %A, align 4
  %B1 = mul i256 %arg0, %arg0
  store i256 %B1, ptr poison, align 4
  %B = and i256 %B1, -1
  %B2 = sdiv i1 true, true
  %L = load i128, ptr %A, align 4
  store ptr %A, ptr @G.5, align 8
  switch i128 %L, label %SW_D [
    i128 8300726005305449511, label %SW_C
    i128 13015471380448831534, label %SW_C3
    i128 11240144841628905689, label %SW_C4
    i128 198293909076145649, label %SW_C5
    i128 11040107213343378176, label %SW_C6
    i128 15977365154101530935, label %SW_C7
    i128 7267210844915984592, label %SW_C8
  ]

BB:                                               ; preds = %SW_C8, %BB9, %SW_C3, %SW_C, %SW_D
  store i1 %B2, ptr @G.1, align 1
  ret i256 %B

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %0
  br label %BB

SW_C3:                                            ; preds = %0
  br label %BB

SW_C4:                                            ; preds = %0
  ret i256 %arg0

SW_C5:                                            ; preds = %0
  %LGV = load i256, ptr @G.3, align 4
  store i256 %LGV, ptr %A10, align 4
  ret i256 %LGV

SW_C6:                                            ; preds = %0
  ret i256 -57896044618658097711785492504343953926634992332820282019728792003956564819968

SW_C7:                                            ; preds = %SW_C7, %0
  br i1 %B2, label %SW_C7, label %BB9

BB9:                                              ; preds = %SW_C7
  br label %BB

SW_C8:                                            ; preds = %0
  br label %BB
}

attributes #0 = { minsize nounwind }
