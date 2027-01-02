; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+zve64x -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i8 0

; Function Attrs: nounwind
define ptr @scalar_stack_align16() #0 {
  %a = alloca <vscale x 2 x i32>, align 8
  %L3 = load i32, ptr %a, align 4
  %c = alloca i64, align 16
  %G2 = getelementptr ptr, ptr %c, i1 false
  %L = load i16, ptr %c, align 2
  call void @extern(ptr %a)
  %G4 = getelementptr ptr, ptr %a, i32 %L3
  %G = getelementptr i8, ptr %c, i16 %L
  store ptr %G, ptr %G2, align 8
  store ptr %G4, ptr %G, align 8
  ret ptr %c
}

declare void @extern(ptr)

attributes #0 = { nounwind }
