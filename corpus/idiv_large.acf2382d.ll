; isel-diff-config: -mtriple=riscv64 -mattr=+zvbb,+zhinx -O3 -verify-machineinstrs
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global i8 0
@G.2 = global i64 9223372036854775807

; Function Attrs: nounwind
define i64 @udiv_i64(i64 %x, i64 %y) #0 {
  %A = alloca i1, align 1
  store i1 false, ptr %A, align 1
  %LGV = load i8, ptr @G.1, align 1
  %res = udiv i64 %x, %y
  switch i8 %LGV, label %SW_D [
    i8 27, label %SW_C
    i8 21, label %SW_C1
    i8 -2, label %SW_C2
  ]

BB:                                               ; preds = %SW_C1, %SW_C
  ret i64 %res

SW_D:                                             ; preds = %0
  %LGV3 = load i64, ptr @G.2, align 4
  ret i64 %LGV3

SW_C:                                             ; preds = %SW_C, %0
  %LGV4 = load i1, ptr @G, align 1
  %L = load i1, ptr %A, align 1
  br i1 %L, label %SW_C, label %BB

SW_C1:                                            ; preds = %0
  br label %BB

SW_C2:                                            ; preds = %0
  ret i64 1
}

; Function Attrs: nounwind
declare i65 @udiv_i65(i65, i65) #0

; Function Attrs: nounwind
declare i128 @udiv_i128(i128, i128) #0

; Function Attrs: nounwind
define i129 @udiv_i129(i129 %x, i129 %y) #0 {
  %C = icmp ugt i129 %y, -1
  %res = udiv i129 %x, %y
  store i1 %C, ptr @G, align 1
  ret i129 %res
}

attributes #0 = { nounwind }
