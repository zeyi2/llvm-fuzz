; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+m,+zhinx -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i128 0
@G.1 = global i64 -1
@G.2 = global i1 true
@G.3 = global i128 -1
@G.4 = global i129 0

; Function Attrs: nounwind
define i64 @udiv_i64(i64 %x, i64 %y) #0 {
  %A3 = alloca i64, align 8
  store i64 poison, ptr %A3, align 4
  %A = alloca <2 x i64>, align 16
  %L = load i64, ptr %A, align 4
  store <2 x i64> poison, ptr %A, align 16
  %LGV = load i64, ptr @G.1, align 4
  %B = sdiv i64 %LGV, 9223372036854775807
  %B2 = or i64 %y, %L
  %res = udiv i64 %x, %y
  %B1 = add <2 x i64> splat (i64 4294967296), zeroinitializer
  store i64 %B, ptr poison, align 4
  store <2 x i64> %B1, ptr %A, align 16
  store i64 %B2, ptr %A3, align 4
  ret i64 %res
}

; Function Attrs: nounwind
declare i65 @udiv_i65(i65, i65) #0

; Function Attrs: nounwind
declare i128 @udiv_i128(i128, i128) #0

; Function Attrs: nounwind
define i129 @udiv_i129(i129 %x, i129 %y) #0 {
  %B1 = urem i129 %x, -340282366920938463463374607431768211456
  %B = lshr i129 %y, %x
  store i129 %B1, ptr @G.4, align 4
  ret i129 %B
}

attributes #0 = { nounwind }
