; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+m,+zba,+zdinx -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i16 0
@G.1 = global i1 false
@G.2 = global i256 -1

; Function Attrs: minsize nounwind
declare i32 @testsize1(i32) #0

; Function Attrs: minsize nounwind
declare i32 @testsize2(i32) #0

; Function Attrs: minsize nounwind
declare i32 @testsize3(i32) #0

; Function Attrs: minsize nounwind
declare i32 @testsize4(i32) #0

; Function Attrs: minsize nounwind
declare i128 @i128_sdiv(i128) #0

; Function Attrs: minsize nounwind
define i256 @i256_sdiv(i256 %arg0) #0 {
  %B2 = and i256 %arg0, %arg0
  %div = sdiv i256 %arg0, 4
  %B = urem i256 %arg0, %div
  %B1 = xor i256 %div, %arg0
  store i256 %B1, ptr poison, align 4
  store i256 %B, ptr @G.2, align 4
  %B3 = udiv i16 0, 1
  store i256 %B, ptr poison, align 4
  store i16 %B3, ptr poison, align 2
  ret i256 %div
}

attributes #0 = { minsize nounwind }
