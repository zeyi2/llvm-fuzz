; isel-diff-config: -mtriple=riscv64 --relocation-model=pic -O1 -verify-machineinstrs
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@global_ext = external global i32
@global_int = internal global i32 0
@G = global i1 false
@G.1 = global <4 x i32> splat (i32 1)

declare void @func()

define ptr @global_addr() #0 {
  %A = alloca i1, align 1
  store i1 true, ptr %A, align 1
  %LGV = load i1, ptr @G, align 1
  %L = load i1, ptr %A, align 1
  switch i1 %L, label %SW_D [
    i1 true, label %SW_C
    i1 false, label %SW_C1
  ]

BB:                                               ; preds = %SW_C
  ret ptr @global_ext

SW_D:                                             ; preds = %0
  ret ptr poison

SW_C:                                             ; preds = %0
  br label %BB

SW_C1:                                            ; preds = %0
  ret ptr poison
}

declare i32 @global_load() #0

declare void @global_store() #0

declare ptr @global_int_addr() #0

define i32 @global_int_load() #0 {
  %A = alloca <4 x i32>, align 16
  store <4 x i32> poison, ptr %A, align 16
  %LGV = load <4 x i32>, ptr @G.1, align 16
  %load = load i32, ptr @global_int, align 4
  %B = xor <4 x i32> splat (i32 -2147483648), %LGV
  store <4 x i32> %B, ptr %A, align 16
  ret i32 %load
}

declare void @global_int_store() #0

define ptr @func_addr() #0 {
  %LGV = load i1, ptr @G, align 1
  %B = udiv i1 false, %LGV
  store i1 %B, ptr @G, align 1
  ret ptr @func
}

attributes #0 = { "target-features"="+tagged-globals" }
