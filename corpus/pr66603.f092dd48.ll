; isel-diff-config: -mtriple=riscv64-- -verify-machineinstrs -mattr=+d -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i8 127

; Function Attrs: nounwind
define i32 @PR66603(double %x) #0 {
  %A2 = alloca ptr, align 8
  store ptr poison, ptr %A2, align 8
  %A = alloca i1, align 1
  %L = load i1, ptr %A, align 1
  store i1 poison, ptr %A, align 1
  %LGV = load i8, ptr @G, align 1
  %as_i8 = fptosi double %x to i8
  %G3 = getelementptr double, ptr %A, i1 %L
  %frozen_i8 = freeze i8 %as_i8
  %C = icmp sge i8 %as_i8, %LGV
  %ext = sext i8 %frozen_i8 to i32
  store i1 %C, ptr %A, align 1
  store ptr %G3, ptr %A2, align 8
  ret i32 %ext
}

attributes #0 = { nounwind }
