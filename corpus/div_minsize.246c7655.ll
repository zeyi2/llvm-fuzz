; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+m,+zvbb,+zfinx -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x float> splat (float +qnan)
@G.1 = global i32 42
@G.2 = global i32 42
@G.3 = global i1 true
@G.4 = global i32 65536

; Function Attrs: minsize nounwind
define i32 @testsize1(i32 %x) #0 {
entry:
  %LGV = load i32, ptr @G.4, align 4
  %div = sdiv i32 %x, 32
  %B = lshr i32 %div, %LGV
  ret i32 %B
}

; Function Attrs: minsize nounwind
define i32 @testsize2(i32 %x) #0 {
entry:
  %LGV = load i32, ptr @G.1, align 4
  %div = sdiv i32 %x, 33
  %B = or i32 %div, %LGV
  store i32 %B, ptr @G.2, align 4
  ret i32 %div
}

; Function Attrs: minsize nounwind
define i32 @testsize3(i32 %x) #0 {
entry:
  %LGV1 = load i1, ptr @G.3, align 1
  %A = alloca <4 x float>, align 16
  store <4 x float> poison, ptr %A, align 16
  %LGV = load <4 x float>, ptr @G, align 16
  br i1 %LGV1, label %T, label %F

BB:                                               ; preds = %BB2, %T
  %B = fsub fast <4 x float> zeroinitializer, %LGV
  %div = udiv i32 %x, 32
  store <4 x float> %B, ptr %A, align 16
  ret i32 %div

T:                                                ; preds = %entry
  br label %BB

F:                                                ; preds = %entry
  br i1 %LGV1, label %T3, label %F4

BB2:                                              ; preds = %T3
  br label %BB

T3:                                               ; preds = %F
  br label %BB2

F4:                                               ; preds = %F
  ret i32 -2147483648
}

; Function Attrs: minsize nounwind
declare i32 @testsize4(i32) #0

; Function Attrs: minsize nounwind
declare i128 @i128_sdiv(i128) #0

; Function Attrs: minsize nounwind
define i256 @i256_sdiv(i256 %arg0) #0 {
  %div = sdiv i256 %arg0, 4
  %C = icmp slt i256 %div, %div
  store i1 %C, ptr poison, align 1
  ret i256 %div
}

attributes #0 = { minsize nounwind }
