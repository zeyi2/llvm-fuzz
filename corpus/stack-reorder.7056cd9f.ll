; isel-diff-config: -mtriple=riscv64 -mcpu=spacemit-a100 -verify-machineinstrs -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true

declare void @callee(ptr)

define void @test_stack_sort() {
  %B = fmul bfloat 3.389530e+38, 0.000000e+00
  %1 = alloca i8, align 32
  %L = load float, ptr %1, align 4
  %C = fcmp olt float %L, 4.200000e+01
  call void @callee(ptr %1)
  store i1 %C, ptr @G, align 1
  store bfloat %B, ptr %1, align 2
  ret void
}
