; isel-diff-config: -mtriple=riscv64-- -verify-machineinstrs -mattr=+d -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i8 -128
@G.1 = global i1 false
@G.2 = global i1 true

; Function Attrs: nounwind
define i32 @PR66603(double %x) #0 {
  %A = alloca i1, align 1
  store i1 false, ptr %A, align 1
  %C2 = fcmp ugt double %x, +inf
  %LGV1 = load i1, ptr @G.2, align 1
  %LGV = load i8, ptr @G, align 1
  %B = shl i1 %LGV1, true
  %as_i8 = fptosi double %x to i8
  %frozen_i8 = freeze i8 %as_i8
  %ext = sext i8 %frozen_i8 to i32
  %C = icmp eq i8 %frozen_i8, %LGV
  store i1 %C, ptr @G.1, align 1
  store i1 %B, ptr @G.2, align 1
  store i1 %C2, ptr @G.1, align 1
  %L = load i1, ptr %A, align 1
  br i1 %L, label %T, label %F

BB:                                               ; preds = %F, %T
  ret i32 %ext

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %0
  br label %BB
}

attributes #0 = { nounwind }
