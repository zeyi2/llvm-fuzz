; isel-diff-config: -mtriple=riscv32 -mattr=+zihintpause,+zfinx -O2 -code-model=medium -verify-machineinstrs
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i128 0
@G.1 = global i1 true
@G.2 = global <8 x i8> zeroinitializer
@G.3 = global bfloat 9.183550e-41

; Function Attrs: nounwind
define i64 @udiv_i64(i64 %x, i64 %y) #0 {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %res = udiv i64 %x, %y
  %C = icmp eq i64 %res, %res
  store i1 %C, ptr %A, align 1
  ret i64 %res
}

; Function Attrs: nounwind
define i65 @udiv_i65(i65 %x, i65 %y) #0 {
  %A2 = alloca i1, align 1
  store i1 poison, ptr %A2, align 1
  %LGV = load bfloat, ptr @G.3, align 2
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %res = udiv i65 %x, %y
  %C = fcmp ugt half 0.000000e+00, 1.000000e+00
  store i1 %C, ptr %A, align 1
  %C1 = fcmp uge bfloat %LGV, 3.389530e+38
  store i1 %C1, ptr %A2, align 1
  ret i65 %res
}

; Function Attrs: nounwind
define i128 @udiv_i128(i128 %x, i128 %y) #0 {
  %LGV = load i128, ptr @G, align 4
  %res = udiv i128 %x, %y
  %B = or i128 %LGV, 170141183460469231731687303715884105727
  store i128 %B, ptr @G, align 4
  %B3 = and <8 x i8> splat (i8 1), splat (i8 -128)
  store <8 x i8> %B3, ptr @G.2, align 8
  ret i128 %res
}

; Function Attrs: nounwind
define i129 @udiv_i129(i129 %x, i129 %y) #0 {
  %C = fcmp oeq double f0x7FEFFFFFFFFFFFFF, 1.000000e+00
  %res = udiv i129 %x, %y
  store i1 %C, ptr @G.1, align 1
  ret i129 %res
}

attributes #0 = { nounwind }
