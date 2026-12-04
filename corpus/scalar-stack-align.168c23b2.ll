; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+v,+zve32x -O1 -code-model=medium
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i32 0
@G.1 = global i1 false
@G.2 = global i1 true

; Function Attrs: nounwind
define ptr @scalar_stack_align16() #0 {
  %A7 = alloca i1, align 1
  store i1 true, ptr %A7, align 1
  %LGV5 = load i1, ptr @G.1, align 1
  %A = alloca i1, align 1
  %L6 = load i1, ptr %A, align 1
  %L8 = load i1, ptr %A7, align 1
  br i1 %L8, label %T3, label %F4

BB2:                                              ; preds = %F4, %T3
  store i1 true, ptr %A, align 1
  %LGV1 = load i1, ptr @G.1, align 1
  %LGV = load i32, ptr @G, align 4
  %L = load i1, ptr %A, align 1
  br i1 %L, label %T, label %F

BB:                                               ; preds = %F, %T
  %a = alloca <vscale x 2 x i32>, align 8
  %c = alloca i64, align 16
  call void @extern(ptr %a)
  %C = icmp uge i32 65536, %LGV
  store i1 %C, ptr @G.1, align 1
  ret ptr %c

T:                                                ; preds = %BB2
  br label %BB

F:                                                ; preds = %BB2
  br label %BB

T3:                                               ; preds = %0
  br label %BB2

F4:                                               ; preds = %F4, %0
  %LGV9 = load i1, ptr @G.2, align 1
  br i1 %LGV9, label %F4, label %BB2
}

declare void @extern(ptr)

attributes #0 = { nounwind }
