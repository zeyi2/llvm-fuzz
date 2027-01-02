; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+m,+zba,+zdinx -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i16 0
@G.1 = global i1 false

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
  %div = sdiv i256 %arg0, 4
  %B1 = xor i256 %div, %arg0
  store i256 %B1, ptr poison, align 4
  ret i256 %div
}

attributes #0 = { minsize nounwind }
