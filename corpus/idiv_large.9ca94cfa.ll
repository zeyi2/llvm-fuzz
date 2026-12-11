; isel-diff-config: -mtriple=riscv64 -mattr=+zhinx -O2 -verify-machineinstrs
; ModuleID = '<stdin>'
source_filename = "<stdin>"

; Function Attrs: nounwind
declare i64 @udiv_i64(i64, i64) #0

; Function Attrs: nounwind
define i65 @udiv_i65(i65 %x, i65 %y) #0 {
  %res = udiv i65 %x, %y
  %C = icmp ule i65 %y, 1
  store i1 %C, ptr poison, align 1
  ret i65 %res
}

; Function Attrs: nounwind
declare i128 @udiv_i128(i128, i128) #0

; Function Attrs: nounwind
define i129 @udiv_i129(i129 %x, i129 %y) #0 {
  %A = alloca i129, align 8
  store i129 poison, ptr %A, align 4
  %res = udiv i129 %x, %y
  %B = or i129 %res, %res
  store i129 %B, ptr %A, align 4
  ret i129 %res
}

attributes #0 = { nounwind }
