; isel-diff-config: -mtriple=riscv64-- -verify-machineinstrs -mattr=+d,+zbkb -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global double 0.000000e+00
@G.1 = global i1 false
@G.2 = global i64 1

; Function Attrs: nounwind
define i32 @PR66603(double %x) #0 {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV1 = load i64, ptr @G.2, align 4
  %LGV = load double, ptr @G, align 8
  %C = fcmp olt double %x, %LGV
  %as_i8 = fptosi double %x to i8
  %frozen_i8 = freeze i8 %as_i8
  %ext = sext i8 %frozen_i8 to i32
  %C2 = icmp slt i64 4294967296, %LGV1
  store i1 %C, ptr @G.1, align 1
  store i1 %C2, ptr %A, align 1
  ret i32 %ext
}

attributes #0 = { nounwind }
