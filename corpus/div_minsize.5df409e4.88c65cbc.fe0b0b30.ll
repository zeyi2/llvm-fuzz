; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+m,+zba,+zhinx -O1 -code-model=small
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i16 0
@G.1 = global i1 false
@G.2 = global i256 340282366920938463463374607431768211456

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
  %B2 = sub i256 %arg0, %arg0
  %A = alloca i1, align 1
  %L = load double, ptr %A, align 8
  store i1 poison, ptr %A, align 1
  %B = urem i1 false, true
  %div = sdiv i256 %arg0, 4
  %B1 = xor i256 %div, %arg0
  store i256 %B1, ptr poison, align 4
  store i1 %B, ptr %A, align 1
  %C = icmp slt i256 %arg0, %arg0
  store i1 %C, ptr poison, align 1
  store i256 %B2, ptr @G.2, align 4
  %C4 = fcmp ogt double %L, +qnan
  store i1 %C4, ptr @G.1, align 1
  ret i256 %div
}

attributes #0 = { minsize nounwind }
