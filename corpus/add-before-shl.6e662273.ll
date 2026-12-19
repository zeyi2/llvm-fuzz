; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -M no-aliases -O3 -code-model=small
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x i32> splat (i32 42)
@G.1 = global i128 0
@G.2 = global i1 true

; Function Attrs: nounwind
define signext i32 @add_small_const(i32 signext %a) #0 {
  %1 = add i32 %a, 1
  %2 = shl i32 %1, 24
  %B = shl i8 -1, 1
  %3 = ashr i32 %2, 24
  store i8 %B, ptr poison, align 1
  ret i32 %3
}

; Function Attrs: nounwind
declare signext i32 @add_large_const(i32 signext) #0

; Function Attrs: nounwind
define signext i32 @add_huge_const(i32 signext %a) #0 {
  %1 = add i32 %a, 32767
  %2 = shl i32 %1, 16
  %B = shl <4 x i32> splat (i32 2147483647), splat (i32 2147483647)
  %3 = ashr i32 %2, 16
  store <4 x i32> %B, ptr @G, align 16
  ret i32 %3
}

; Function Attrs: nounwind
define signext i24 @add_non_machine_type(i24 signext %a) #0 {
  %A8 = alloca i1, align 1
  store i1 false, ptr %A8, align 1
  %A = alloca i1, align 1
  store i1 true, ptr %A, align 1
  %LGV = load i128, ptr @G.1, align 4
  %1 = add i24 %a, 256
  switch i128 %LGV, label %SW_D [
    i128 8647520769227261750, label %SW_C
    i128 15453817023106750247, label %SW_C1
    i128 442790127456515235, label %SW_C2
    i128 4652664652729071668, label %SW_C3
    i128 6336329627330046612, label %SW_C4
    i128 16336129357358276972, label %SW_C5
  ]

BB:                                               ; preds = %SW_C5, %SW_C4, %SW_C3, %SW_C2, %SW_C1, %SW_C, %SW_D
  %2 = shl i24 %1, 12
  ret i24 %2

SW_D:                                             ; preds = %SW_D, %0
  %LGV6 = load i1, ptr @G.2, align 1
  br i1 %LGV6, label %BB, label %SW_D

SW_C:                                             ; preds = %0
  br label %BB

SW_C1:                                            ; preds = %0
  br label %BB

SW_C2:                                            ; preds = %0
  br label %BB

SW_C3:                                            ; preds = %SW_C3, %0
  %LGV7 = load i1, ptr @G.2, align 1
  %L = load i1, ptr %A, align 1
  br i1 %L, label %BB, label %SW_C3

SW_C4:                                            ; preds = %0
  br label %BB

SW_C5:                                            ; preds = %SW_C5, %0
  %L9 = load i1, ptr %A8, align 1
  br i1 %L9, label %SW_C5, label %BB
}

; Function Attrs: nounwind
define i128 @add_wide_operand(i128 %a) #0 {
  %LGV = load i1, ptr @G.2, align 1
  %A = alloca i128, align 8
  %L = load i1, ptr %A, align 1
  br i1 %L, label %T, label %F

BB:                                               ; preds = %F
  store i128 poison, ptr %A, align 4
  %B = add i128 %a, %a
  %1 = add i128 %a, 5192296858534827628530496329220096
  %2 = shl i128 %1, 3
  store i128 %B, ptr %A, align 4
  ret i128 %2

T:                                                ; preds = %0
  ret i128 0

F:                                                ; preds = %0
  br label %BB
}

attributes #0 = { nounwind }
