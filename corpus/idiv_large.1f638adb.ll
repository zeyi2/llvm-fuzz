; isel-diff-config: -mtriple=riscv32 -mattr=+m,+zhinx -O1 -verify-machineinstrs
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i128 0
@G.1 = global i64 -1
@G.2 = global i1 true
@G.3 = global i128 -1

; Function Attrs: nounwind
define i64 @udiv_i64(i64 %x, i64 %y) #0 {
  %LGV = load i64, ptr @G.1, align 4
  %B = sdiv i64 %LGV, 9223372036854775807
  %res = udiv i64 %x, %y
  store i64 %B, ptr poison, align 4
  ret i64 %res
}

; Function Attrs: nounwind
declare i65 @udiv_i65(i65, i65) #0

; Function Attrs: nounwind
define i128 @udiv_i128(i128 %x, i128 %y) #0 {
  %A = alloca i128, align 8
  store i128 poison, ptr %A, align 4
  %LGV1 = load i1, ptr @G.2, align 1
  %LGV = load i128, ptr @G, align 4
  %B5 = shl i128 %y, %LGV
  store i128 %B5, ptr %A, align 4
  switch i1 %LGV1, label %SW_D [
    i1 false, label %SW_C
    i1 true, label %SW_C2
  ]

BB:                                               ; preds = %SW_C2, %SW_C
  %res = udiv i128 %x, %y
  %B = srem i128 %LGV, %x
  store i128 %B, ptr @G, align 4
  ret i128 %res

SW_D:                                             ; preds = %0
  %LGV3 = load i128, ptr @G.3, align 4
  ret i128 %LGV3

SW_C:                                             ; preds = %0
  br label %BB

SW_C2:                                            ; preds = %0
  br label %BB
}

; Function Attrs: nounwind
define i129 @udiv_i129(i129 %x, i129 %y) #0 {
  %B = lshr i129 %y, %x
  ret i129 %B
}

attributes #0 = { nounwind }
